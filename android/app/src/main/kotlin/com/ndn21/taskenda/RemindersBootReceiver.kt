package com.ndn21.taskenda

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log
import com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver
import org.json.JSONArray
import java.time.LocalDateTime
import java.time.ZoneId

// SharedPreferences file and key where flutter_local_notifications keeps the
// scheduled notifications (FlutterLocalNotificationsPlugin.SCHEDULED_NOTIFICATIONS,
// a Gson array of NotificationDetails). Internal to the plugin: check it when
// the plugin is updated (written against 19.5.0).
private const val PLUGIN_CACHE = "scheduled_notifications"

/** Reminders missed by more than this while the phone was off are dropped. */
private const val MISSED_GRACE_MILLIS = 60 * 60 * 1000L

/**
 * Replaces the plugin's boot receiver in the manifest. At boot (and after an
 * app update) the plugin schedules again every reminder in its cache without
 * looking at the time, so Android fires the past ones at once: a phone left
 * off for days showed the whole backlog, also for items deleted meanwhile on
 * another device. Here the one-shot reminders due more than
 * [MISSED_GRACE_MILLIS] ago are removed from the cache first (a short
 * restart still shows the reminder it just missed), then the plugin's
 * receiver runs as before. The app schedules again what is still due at the
 * next start.
 */
class RemindersBootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        try {
            dropMissedReminders(context, System.currentTimeMillis())
        } catch (e: Exception) {
            // Never block the reschedule: at worst the old behavior.
            Log.e(TAG, "Could not drop missed reminders", e)
        }
        ScheduledNotificationBootReceiver().onReceive(context, intent)
    }

    private fun dropMissedReminders(context: Context, now: Long) {
        val prefs = context.getSharedPreferences(PLUGIN_CACHE, Context.MODE_PRIVATE)
        val json = prefs.getString(PLUGIN_CACHE, null) ?: return
        val all = JSONArray(json)
        val kept = JSONArray()
        for (i in 0 until all.length()) {
            val n = all.getJSONObject(i)
            val at = oneShotTime(n)
            if (at == null || at >= now - MISSED_GRACE_MILLIS) kept.put(n)
        }
        val dropped = all.length() - kept.length()
        if (dropped == 0) return
        prefs.edit().putString(PLUGIN_CACHE, kept.toString()).commit()
        Log.i(TAG, "Dropped $dropped missed reminders")
    }

    /**
     * Epoch millis of a one-shot `zonedSchedule` notification (the only kind
     * the app schedules), null for repeating ones or any other kind, which
     * are left to the plugin.
     */
    private fun oneShotTime(n: org.json.JSONObject): Long? {
        val repeating = listOf(
            "repeatInterval",
            "repeatIntervalMilliseconds",
            "matchDateTimeComponents",
            "scheduledNotificationRepeatFrequency",
        ).any { n.has(it) && !n.isNull(it) }
        if (repeating) return null
        val dateTime = n.optString("scheduledDateTime").ifEmpty { return null }
        val zone = n.optString("timeZoneName").ifEmpty { return null }
        return LocalDateTime.parse(dateTime).atZone(ZoneId.of(zone)).toInstant().toEpochMilli()
    }

    private companion object {
        const val TAG = "RemindersBootReceiver"
    }
}
