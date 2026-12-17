package com.bokrez.luroka

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Intent
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

internal class ReadyToWatchNotificationChannel(private val activity: LurokaActivity) {
  private val manager get() = activity.getSystemService(NotificationManager::class.java)
  private var flutter: MethodChannel? = null
  private var pendingOpen: Map<String, String?>? = null

  fun accept(intent: Intent?) {
    val profile = intent?.getStringExtra(PROFILE_EXTRA) ?: return
    val destination = intent.getStringExtra(DESTINATION_EXTRA) ?: "requests"
    val favoriteKey = intent.getStringExtra(FAVORITE_EXTRA)
    val requestKey = intent.getStringExtra(REQUEST_EXTRA)
    intent.removeExtra(PROFILE_EXTRA)
    intent.removeExtra(DESTINATION_EXTRA)
    intent.removeExtra(FAVORITE_EXTRA)
    intent.removeExtra(REQUEST_EXTRA)
    if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) return
    pendingOpen = mapOf("profile" to profile, "destination" to destination, "favoriteKey" to favoriteKey, "requestKey" to requestKey)
    flutter?.invokeMethod("opened", null)
  }

  fun register(engine: FlutterEngine) {
    flutter = MethodChannel(engine.dartExecutor.binaryMessenger, "com.luroka/ready_to_watch_notifications")
    flutter?.setMethodCallHandler { call, result ->
      when (call.method) {
        "allowed" -> result.success(allowed())
        "show" -> {
          val profile = call.argument<String>("profile")
          val title = call.argument<String>("title")
          val body = call.argument<String>("body")
          val destination = call.argument<String>("destination") ?: "requests"
          val favoriteKey = call.argument<String>("favoriteKey")
          val requestKey = call.argument<String>("requestKey")
          result.success(profile != null && title != null && show(profile, title, body, destination, favoriteKey, requestKey))
        }
        "clear" -> {
          manager.cancel(REQUEST_NOTIFICATION_ID)
          manager.cancel(FAVORITE_NOTIFICATION_ID)
          pendingOpen = null
          result.success(null)
        }
        "takeOpenedNotification" -> {
          result.success(pendingOpen)
          pendingOpen = null
        }
        else -> result.notImplemented()
      }
    }
  }

  private fun allowed(): Boolean {
    if (!manager.areNotificationsEnabled()) return false
    return android.os.Build.VERSION.SDK_INT < 26 ||
      manager.getNotificationChannel(CHANNEL_ID)?.importance != NotificationManager.IMPORTANCE_NONE
  }

  private fun show(profile: String, title: String, body: String?, destination: String, favoriteKey: String?, requestKey: String?): Boolean {
    if (!allowed()) return false
    val id = if (destination == "favorites") FAVORITE_NOTIFICATION_ID else REQUEST_NOTIFICATION_ID
    val intent = Intent(activity, LurokaActivity::class.java)
      .putExtra(PROFILE_EXTRA, profile)
      .putExtra(DESTINATION_EXTRA, destination)
      .putExtra(FAVORITE_EXTRA, favoriteKey)
      .putExtra(REQUEST_EXTRA, requestKey)
    val open = PendingIntent.getActivity(
      activity, id, intent, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    )
    val builder = if (android.os.Build.VERSION.SDK_INT >= 26) {
      manager.createNotificationChannel(NotificationChannel(CHANNEL_ID, title, NotificationManager.IMPORTANCE_HIGH))
      Notification.Builder(activity, CHANNEL_ID)
    } else {
      @Suppress("DEPRECATION")
      Notification.Builder(activity).setPriority(Notification.PRIORITY_HIGH)
    }
    if (body != null) builder.setStyle(Notification.BigTextStyle().bigText(body))
    val notification = builder
      .setSmallIcon(android.R.drawable.ic_media_play)
      .setContentTitle(title)
      .setContentText(body)
      .setVisibility(Notification.VISIBILITY_PRIVATE)
      .setContentIntent(open)
      .setAutoCancel(true)
      .build()
    return try {
      manager.notify(id, notification)
      true
    } catch (_: SecurityException) {
      false
    }
  }

  private companion object {
    const val CHANNEL_ID = "ready_to_watch"
    const val REQUEST_NOTIFICATION_ID = 0x4C525457
    const val FAVORITE_NOTIFICATION_ID = 0x4C525458
    const val PROFILE_EXTRA = "com.bokrez.luroka.READY_PROFILE"
    const val DESTINATION_EXTRA = "com.bokrez.luroka.READY_DESTINATION"
    const val FAVORITE_EXTRA = "com.bokrez.luroka.READY_FAVORITE"
    const val REQUEST_EXTRA = "com.bokrez.luroka.READY_REQUEST"
  }
}
