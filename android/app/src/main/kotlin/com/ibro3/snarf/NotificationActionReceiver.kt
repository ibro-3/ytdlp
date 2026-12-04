package com.ibro3.snarf

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import com.ibro3.snarf.MainActivity.Companion.EXTRA_TASK_ID
import com.ibro3.snarf.MainActivity.Companion.NOTIFICATION_RETRY_ACTION

/**
 * Receives completion-notification action taps (e.g. Retry) and forwards them
 * to [MainActivity], which relays to the Dart `onNotificationAction` callback.
 */
class NotificationActionReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != NOTIFICATION_RETRY_ACTION) return
        val taskId = intent.getStringExtra(EXTRA_TASK_ID) ?: return
        val launch = Intent(context, MainActivity::class.java)
            .setAction(NOTIFICATION_RETRY_ACTION)
            .putExtra(EXTRA_TASK_ID, taskId)
            .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP)
        context.startActivity(launch)
    }
}
