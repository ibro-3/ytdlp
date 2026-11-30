package com.ibro3.snarf

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat

/// Foreground service for active downloads.
///
/// Keeping a foreground service running prevents Android from killing the
/// process while the Dart download loop is active, and gives the user a
/// persistent progress notification. This is a product-level decision: M3
/// publishes no notification layout tokens.
class DownloadForegroundService : Service() {
    companion object {
        private const val CHANNEL_ID = "downloads"
        private const val NOTIFICATION_ID = 1001
        private const val ACTION_START = "start"
        private const val ACTION_UPDATE = "update"
        private const val ACTION_STOP = "stop"
        private const val EXTRA_TITLE = "title"
        private const val EXTRA_CONTENT = "content"
        private const val EXTRA_PROGRESS = "progress"

        fun start(context: Context, title: String) =
            send(context, ACTION_START, title, "Starting download", 0)

        fun update(context: Context, title: String, content: String, progress: Int) =
            send(context, ACTION_UPDATE, title, content, progress)

        fun stop(context: Context) = send(context, ACTION_STOP, "", "", 0)

        private fun send(
            context: Context,
            action: String,
            title: String,
            content: String,
            progress: Int,
        ) {
            val intent = Intent(context, DownloadForegroundService::class.java)
                .setAction(action)
                .putExtra(EXTRA_TITLE, title)
                .putExtra(EXTRA_CONTENT, content)
                .putExtra(EXTRA_PROGRESS, progress)
            when {
                action == ACTION_STOP -> {
                    // A stop command must not go through startForegroundService:
                    // onStartCommand handles it by calling stopForeground(), and
                    // Android 12+ then kills the app for never calling
                    // startForeground() (ForegroundServiceDidNotStartInTime).
                    try {
                        context.startService(intent)
                    } catch (e: IllegalStateException) {
                        // The service was not running — nothing to stop.
                    }
                }
                Build.VERSION.SDK_INT >= Build.VERSION_CODES.O ->
                    context.startForegroundService(intent)
                else -> context.startService(intent)
            }
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
            return START_NOT_STICKY
        }
        val title = intent?.getStringExtra(EXTRA_TITLE) ?: "Downloading"
        val content = intent?.getStringExtra(EXTRA_CONTENT) ?: ""
        val progress = intent?.getIntExtra(EXTRA_PROGRESS, 0) ?: 0
        startForeground(NOTIFICATION_ID, buildNotification(title, content, progress))
        return START_STICKY
    }

    private fun buildNotification(
        title: String,
        content: String,
        progress: Int,
    ): android.app.Notification {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "Downloads",
                NotificationManager.IMPORTANCE_LOW,
            )
            getSystemService(NotificationManager::class.java)
                .createNotificationChannel(channel)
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
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.stat_sys_download)
            .setContentTitle(title)
            .setContentText(content)
            .setContentIntent(openIntent)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setProgress(100, progress.coerceIn(0, 100), progress <= 0)
            .build()
    }
}
