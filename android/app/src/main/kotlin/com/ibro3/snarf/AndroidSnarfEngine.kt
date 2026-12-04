package com.ibro3.snarf

import android.content.Context
import android.os.Handler
import android.os.Looper
import java.io.File
import com.yausername.aria2c.Aria2c
import com.yausername.ffmpeg.FFmpeg
import com.yausername.youtubedl_android.YoutubeDL
import com.yausername.youtubedl_android.YoutubeDLRequest
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * Native Android engine for the download feature.
 *
 * youtubedl-android bundles CPython, yt-dlp, ffmpeg and aria2c as native
 * libraries, so no executable is written to the app's data directory (which
 * Android 10+ forbids executing). Dart talks to it over two channels: method
 * calls for commands and an event stream for progress.
 */
class AndroidSnarfEngine(
    private val context: Context,
    private val messenger: BinaryMessenger,
) {
    companion object {
        const val METHOD_CHANNEL = "com.ibro3.snarf/engine"
        const val PROGRESS_CHANNEL = "com.ibro3.snarf/progress"
    }

    private val mainHandler = Handler(Looper.getMainLooper())
    private var events: EventChannel.EventSink? = null
    private var initialized = false
    private var initError: String? = null

    fun register() {
        MethodChannel(messenger, METHOD_CHANNEL).setMethodCallHandler(::onMethodCall)
        EventChannel(messenger, PROGRESS_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, sink: EventChannel.EventSink) {
                    events = sink
                }

                override fun onCancel(arguments: Any?) {
                    events = null
                }
            },
        )
    }

    /** Returns null when the bundled engine is ready, otherwise the reason. */
    private fun initialize(): String? {
        if (initialized) return null
        val error = initError
        if (error != null) return error
        return try {
            val app = context.applicationContext
            YoutubeDL.getInstance().init(app)
            FFmpeg.getInstance().init(app)
            Aria2c.getInstance().init(app)
            initialized = true
            null
        } catch (e: Exception) {
            val message = e.message ?: e.toString()
            initError = message
            message
        }
    }

    private fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        // Native extraction is blocking; MethodChannel handlers run on the
        // platform thread, so always hop to a worker thread.
        Thread {
            try {
                when (call.method) {
                    "available" -> resultOnMain { result.success(initialize() == null) }
                    "version" -> {
                        val error = initialize()
                        if (error != null) {
                            resultOnMain { result.error("ENGINE", error, null) }
                        } else {
                            resultOnMain {
                                result.success(YoutubeDL.getInstance().version(context.applicationContext))
                            }
                        }
                    }
                    "inspect" -> inspect(call, result, playlist = false)
                    "inspectPlaylist" -> inspect(call, result, playlist = true)
                    "search" -> inspect(call, result, playlist = false)
                    "download" -> download(call, result)
                    "cancel" -> {
                        val taskId = call.argument<String>("taskId")
                        if (taskId != null) YoutubeDL.getInstance().destroyProcessById(taskId)
                        resultOnMain { result.success(true) }
                    }
                    "runCommand" -> {
                        val error = initialize()
                        if (error != null) {
                            resultOnMain { result.error("ENGINE", error, null) }
                        } else {
                            val commands = call.argument<List<String>>("commands") ?: emptyList()
                            val request = YoutubeDLRequest(call.argument<String>("url") ?: "")
                            request.addCommands(commands)
                            val response = YoutubeDL.getInstance().execute(request)
                            resultOnMain { result.success(response.out + "\n" + response.err) }
                        }
                    }
                    "readLog" -> {
                        val taskId = call.argument<String>("taskId")
                        val file = File(File(context.filesDir, "logs"), "$taskId.log")
                        resultOnMain {
                            result.success(if (file.exists()) file.readText() else null)
                        }
                    }
                    "update" -> {
                        if (BuildConfig.FDROID) {
                            resultOnMain {
                                result.error("FDROID", "Runtime updates are disabled in F-Droid builds", null)
                            }
                        } else {
                            val error = initialize()
                            if (error != null) {
                                resultOnMain { result.error("ENGINE", error, null) }
                            } else {
                                val channel = call.argument<String>("channel") ?: "stable"
                                if (channel == "stable") {
                                    YoutubeDL.getInstance().updateYoutubeDL(context.applicationContext)
                                } else {
                                    val request = YoutubeDLRequest("")
                                    request.addCommands(
                                        listOf("-U", "--update-to", "$channel@latest")
                                    )
                                    YoutubeDL.getInstance().execute(request)
                                }
                                resultOnMain { result.success(true) }
                            }
                        }
                    }
                    else -> resultOnMain { result.notImplemented() }
                }
            } catch (e: Exception) {
                resultOnMain {
                    result.error("ENGINE", e.message ?: e.toString(), null)
                }
            }
        }.start()
    }

    private fun resultOnMain(body: () -> Unit) {
        mainHandler.post(body)
    }

    private fun requireUrl(call: MethodCall): String {
        return call.argument<String>("url")?.takeIf { it.isNotBlank() }
            ?: throw IllegalArgumentException("Missing URL")
    }

    private fun inspect(call: MethodCall, result: MethodChannel.Result, playlist: Boolean) {
        val error = initialize()
        if (error != null) {
            resultOnMain { result.error("ENGINE", error, null) }
            return
        }
        val fromDart = call.argument<List<String>>("commands")
        val options = if (!fromDart.isNullOrEmpty()) {
            fromDart.toMutableList()
        } else {
            mutableListOf("--dump-single-json", "--no-warnings").also {
                if (playlist) it.add("--flat-playlist") else it.add("--no-playlist")
            }
        }
        val request = YoutubeDLRequest(requireUrl(call))
        request.addCommands(options)
        val response = YoutubeDL.getInstance().execute(request)
        if (response.exitCode != 0 && response.out.isBlank()) {
            throw IllegalStateException(response.err.ifBlank { "yt-dlp exited with ${response.exitCode}" })
        }
        resultOnMain { result.success(response.out) }
    }

    private fun download(call: MethodCall, result: MethodChannel.Result) {
        val error = initialize()
        if (error != null) {
            resultOnMain { result.error("ENGINE", error, null) }
            return
        }
        val taskId = call.argument<String>("taskId")
            ?: throw IllegalArgumentException("Missing taskId")
        val formatId = call.argument<String>("formatId")
            ?: throw IllegalArgumentException("Missing formatId")
        val template = "PROGRESS|%(progress.status)s|%(progress.downloaded_bytes)s|" +
            "%(progress.total_bytes)s|%(progress.speed)s|%(progress.eta)s"
        val outputDirectory = call.argument<String>("outputDirectory").orEmpty()
        val fileNameTemplate = call.argument<String>("fileNameTemplate")
            ?: "%(title)s [%(id)s].%(ext)s"
        // yt-dlp inherits the process CWD, which is not writable on Android.
        // Always give it an absolute output template inside the app's folder.
        val outputTemplate = if (outputDirectory.isEmpty()) {
            fileNameTemplate
        } else {
            "$outputDirectory/$fileNameTemplate"
        }
        // Dart builds the full option list so both engines behave identically.
        // The legacy branch keeps older callers working during an app update.
        val fromDart = call.argument<List<String>>("commands")
        val commands = if (!fromDart.isNullOrEmpty()) {
            fromDart.toMutableList()
        } else {
            mutableListOf(
                "--newline",
                "--continue",
                "--progress",
                "--progress-template",
                template,
                "--print",
                "after_move:filepath",
                "-f",
                formatId,
                "-o",
                outputTemplate,
            ).also {
                if (call.argument<Boolean>("useAria2c") == true) {
                    it += listOf(
                        "--downloader",
                        "libaria2c.so",
                        "--downloader",
                        "dash,m3u8:native",
                    )
                }
            }
        }
        // The shared builder ends with `--` followed by the URL; the library
        // already receives the URL separately, so drop that trailing pair.
        val options = if (commands.size >= 2 && commands[commands.size - 2] == "--") {
            commands.dropLast(2)
        } else {
            commands
        }
        val request = YoutubeDLRequest(requireUrl(call))
        request.addCommands(options)
        val response = YoutubeDL.getInstance().execute(request, taskId) { progress, eta, line ->
            emitProgress(taskId, progress, eta, line)
        }
        try {
            val logs = File(context.filesDir, "logs")
            logs.mkdirs()
            File(logs, "$taskId.log").writeText(
                response.out + "\n" + response.err
            )
        } catch (_: Exception) {
            // Logging must never fail the download.
        }
        val outputPath = response.out
            .lines()
            .map { it.trim() }
            .lastOrNull { it.isNotEmpty() && !it.startsWith("[") && it.contains('/') }
        resultOnMain { result.success(outputPath) }
    }

    /** Sends both our template's rich fields and the library's parsed fallback. */
    private fun emitProgress(taskId: String, progress: Float, eta: Long, line: String) {
        val event = mutableMapOf<String, Any?>("taskId" to taskId)
        if (line.startsWith("PROGRESS|")) {
            val parts = line.split("|")
            if (parts.size >= 6) {
                event["status"] = parts[1].trim()
                event["downloadedBytes"] = parts[2].trim().toLongOrNull()
                event["totalBytes"] = parts[3].trim().toLongOrNull()
                event["speedText"] = parts[4].trim().takeIf { it.isNotEmpty() && it != "None" }
                event["etaSeconds"] = parts[5].trim().toDoubleOrNull() ?: eta
            }
        } else {
            event["status"] = if (progress >= 100f) "finished" else "downloading"
            event["speedText"] = Regex("""at\s+([0-9.]+[KMG]?i?B/s)""").find(line)?.groupValues?.get(1)
            event["etaSeconds"] = if (eta >= 0) eta.toDouble() else null
        }
        if (!event.containsKey("etaSeconds")) event["etaSeconds"] = null
        if (!event.containsKey("speedText")) event["speedText"] = null
        if (progress >= 0f && !event.containsKey("downloadedBytes")) {
            event["percent"] = (progress / 100f).coerceIn(0f, 1f)
        }
        resultOnMain { events?.success(event) }
    }
}
