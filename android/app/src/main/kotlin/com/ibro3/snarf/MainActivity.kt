package com.ibro3.snarf

import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.net.ConnectivityManager
import android.net.Uri
import android.os.Build
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "com.ibro3.snarf/platform"
        private const val LINK_CHANNEL = "com.ibro3.snarf/link"
    }

    private var linkChannel: MethodChannel? = null
    private var pendingLink: String? = null

    override fun onCreate(savedInstanceState: android.os.Bundle?) {
        pendingLink = extractLink(intent)
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        extractLink(intent)?.let { link ->
            pendingLink = link
            linkChannel?.invokeMethod("newLink", link)
        }
    }

    private fun extractLink(intent: Intent?): String? {
        val shared = intent?.getStringExtra(Intent.EXTRA_TEXT)?.trim()
        if (!shared.isNullOrEmpty()) return shared
        return intent?.data?.toString()?.takeIf { it.isNotBlank() }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Bundled yt-dlp / ffmpeg / aria2c engine for the download feature.
        AndroidSnarfEngine(
            applicationContext,
            flutterEngine.dartExecutor.binaryMessenger,
        ).register()
        linkChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            LINK_CHANNEL,
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "consumePendingLink" -> {
                        result.success(pendingLink)
                        pendingLink = null
                    }
                    else -> result.notImplemented()
                }
            }
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "openFile" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrEmpty()) {
                            result.error("INVALID_ARGUMENT", "Missing path", null)
                        } else {
                            result.success(openFile(path))
                        }
                    }
                    "startBackgroundSession" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                            ActivityCompat.requestPermissions(
                                this,
                                arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                                2001,
                            )
                        }
                        DownloadForegroundService.start(
                            applicationContext,
                            call.argument<String>("title") ?: "Downloading",
                        )
                        result.success(true)
                    }
                    "updateBackgroundSession" -> {
                        DownloadForegroundService.update(
                            applicationContext,
                            call.argument<String>("title") ?: "Downloading",
                            call.argument<String>("content") ?: "",
                            call.argument<Int>("progress") ?: 0,
                        )
                        result.success(true)
                    }
                    "stopBackgroundSession" -> {
                        DownloadForegroundService.stop(applicationContext)
                        result.success(true)
                    }
                    "notifyCompletion" -> {
                        notifyCompletion(
                            call.argument<String>("title") ?: "Download",
                            call.argument<String>("body") ?: "",
                            call.argument<Boolean>("failure") == true,
                        )
                        result.success(true)
                    }
                    "isMetered" -> {
                        val manager =
                            getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
                        result.success(manager.isActiveNetworkMetered)
                    }
                    "shareFile" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrEmpty()) {
                            result.error("INVALID_ARGUMENT", "Missing path", null)
                        } else {
                            result.success(shareFile(path))
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun notifyCompletion(title: String, body: String, failure: Boolean) {
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                "downloads_complete",
                "Completed downloads",
                if (failure) NotificationManager.IMPORTANCE_HIGH
                else NotificationManager.IMPORTANCE_DEFAULT,
            )
            manager.createNotificationChannel(channel)
        }
        val openIntent = packageManager
            .getLaunchIntentForPackage(packageName)
            ?.let { intent ->
                PendingIntent.getActivity(
                    this,
                    0,
                    intent,
                    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
                )
            }
        val notification = NotificationCompat.Builder(this, "downloads_complete")
            .setSmallIcon(
                if (failure) android.R.drawable.stat_notify_error
                else android.R.drawable.stat_sys_download_done
            )
            .setContentTitle(title)
            .setContentText(body)
            .setContentIntent(openIntent)
            .setAutoCancel(true)
            .setPriority(
                if (failure) NotificationCompat.PRIORITY_HIGH
                else NotificationCompat.PRIORITY_DEFAULT
            )
            .build()
        manager.notify(title.hashCode() + body.hashCode(), notification)
    }

    private fun openFile(path: String): Boolean {
        val file = java.io.File(path)
        if (!file.exists()) return false
        val uri: Uri = FileProvider.getUriForFile(
            this,
            "$packageName.fileprovider",
            file,
        )
        val mime = when (file.extension.lowercase()) {
            "mp4" -> "video/mp4"
            "webm" -> "video/webm"
            "mkv" -> "video/x-matroska"
            "m4a", "mp3" -> "audio/mpeg"
            else -> "*/*"
        }
        val intent = Intent(Intent.ACTION_VIEW)
            .setDataAndType(uri, mime)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        startActivity(Intent.createChooser(intent, "Open with"))
        return true
    }

    private fun shareFile(path: String): Boolean {
        val file = java.io.File(path)
        if (!file.exists()) return false
        val uri: Uri = FileProvider.getUriForFile(
            this,
            "$packageName.fileprovider",
            file,
        )
        val mime = when (file.extension.lowercase()) {
            "mp4" -> "video/mp4"
            "webm" -> "video/webm"
            "mkv" -> "video/x-matroska"
            "m4a" -> "audio/mp4"
            "mp3" -> "audio/mpeg"
            else -> "*/*"
        }
        val intent = Intent(Intent.ACTION_SEND)
            .setType(mime)
            .putExtra(Intent.EXTRA_STREAM, uri)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        startActivity(Intent.createChooser(intent, "Share via"))
        return true
    }
}
