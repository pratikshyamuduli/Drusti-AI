
package org.drustiai.mobile

import android.Manifest
import android.app.NotificationManager
import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val channelName =
        "org.drustiai.mobile/notification_access"

    private val notificationRequestCode = 6021

    private var pendingPermissionResult:
        MethodChannel.Result? = null

    override fun configureFlutterEngine(
        flutterEngine: FlutterEngine
    ) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channelName
        ).setMethodCallHandler { call, result ->

            when (call.method) {

                "isNotificationAccessGranted" -> {
                    result.success(hasListenerAccess())
                }

                "areAppNotificationsEnabled" -> {
                    result.success(
                        notificationsEnabled()
                    )
                }

                "openNotificationAccessSettings" -> {
                    try {
                        startActivity(
                            Intent(
                                Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS
                            )
                        )
                        result.success(true)
                    } catch (e: Exception) {
                        result.error(
                            "SETTINGS_UNAVAILABLE",
                            "Could not open notification access settings.",
                            null
                        )
                    }
                }

                "requestPostNotifications" -> {
                    requestAlertPermission(result)
                }

                else -> result.notImplemented()
            }
        }
    }

    private fun hasListenerAccess(): Boolean {
        val component = ComponentName(
            this,
            DrustiNotificationListener::class.java
        )

        val enabled = Settings.Secure.getString(
            contentResolver,
            "enabled_notification_listeners"
        ) ?: return false

        return enabled.split(":").any {
            ComponentName.unflattenFromString(it) == component
        }
    }

    private fun notificationsEnabled(): Boolean {
        val manager = getSystemService(
            NOTIFICATION_SERVICE
        ) as NotificationManager

        return manager.areNotificationsEnabled()
    }

    private fun requestAlertPermission(
        result: MethodChannel.Result
    ) {
        if (
            Build.VERSION.SDK_INT <
            Build.VERSION_CODES.TIRAMISU
        ) {
            result.success(notificationsEnabled())
            return
        }

        if (
            checkSelfPermission(
                Manifest.permission.POST_NOTIFICATIONS
            ) == PackageManager.PERMISSION_GRANTED
        ) {
            result.success(notificationsEnabled())
            return
        }

        if (pendingPermissionResult != null) {
            result.error(
                "REQUEST_IN_PROGRESS",
                "A permission request is already open.",
                null
            )
            return
        }

        pendingPermissionResult = result

        requestPermissions(
            arrayOf(
                Manifest.permission.POST_NOTIFICATIONS
            ),
            notificationRequestCode
        )
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(
            requestCode,
            permissions,
            grantResults
        )

        if (requestCode == notificationRequestCode) {
            val granted =
                grantResults.isNotEmpty() &&
                grantResults[0] ==
                    PackageManager.PERMISSION_GRANTED

            pendingPermissionResult?.success(granted)
            pendingPermissionResult = null
        }
    }
}
