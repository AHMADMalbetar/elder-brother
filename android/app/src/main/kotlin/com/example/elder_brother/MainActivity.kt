package com.example.elder_brother

import android.app.NotificationManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.provider.Settings
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    private var previousInterruptionFilter: Int? = null
    private var focusModeActive = false
    private val pendingLauncherAliasCleanup = linkedSetOf<String>()

    override fun onStart() {
        super.onStart()
        scheduleStaleLauncherAliasCleanup()
    }

    override fun onStop() {
        super.onStop()
        if (pendingLauncherAliasCleanup.isEmpty()) return
        val aliases = pendingLauncherAliasCleanup.toList()
        pendingLauncherAliasCleanup.clear()
        // Disabling the manifest-enabled alias while the activity is in the
        // foreground can make some launchers finish the current task. Wait
        // until the activity is backgrounded so changing icons never drops
        // the user out of the running session.
        aliases.forEach { alias ->
            try {
                packageManager.setComponentEnabledSetting(
                    componentFor(alias),
                    if (alias == initialDefaultAlias) {
                        PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                    } else {
                        PackageManager.COMPONENT_ENABLED_STATE_DEFAULT
                    },
                    PackageManager.DONT_KILL_APP
                )
            } catch (_: SecurityException) {
                // The icon was already applied; cleanup can be retried next time.
            } catch (_: IllegalArgumentException) {
                // The icon was already applied; cleanup can be retried next time.
            }
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "elder_brother/video_focus_mode"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "isPolicyAccessGranted" -> {
                    result.success(isNotificationPolicyAccessGranted())
                }
                "openPolicyAccessSettings" -> {
                    openNotificationPolicyAccessSettings()
                    result.success(null)
                }
                "enterFocusMode" -> {
                    result.success(enterFocusMode())
                }
                "exitFocusMode" -> {
                    result.success(exitFocusMode())
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "elder_brother/screen_security"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "enableSecureScreen" -> runOnUiThread {
                    window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(null)
                }
                "disableSecureScreen" -> runOnUiThread {
                    window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(null)
                }
                // Android protection is preventative through FLAG_SECURE. The
                // iOS-only capture monitor uses this method for its initial state.
                "isScreenCaptured" -> result.success(false)
                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "elder_brother/device_security"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "assessDevice" -> result.success(
                    mapOf(
                        "isRooted" to isProbablyRooted(),
                        "isJailbroken" to false,
                        "isEmulator" to isProbablyEmulator()
                    )
                )
                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "elder_brother/app_icon"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "isSupported" -> result.success(
                    Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP &&
                        launcherAliasesAvailable()
                )
                "getCurrentIcon" -> result.success(currentLauncherIconId())
                "setIcon" -> {
                    val iconId = call.argument<String>("iconId") ?: DEFAULT_ICON_ID
                    result.success(setLauncherIcon(iconId))
                }
                "resetIcon" -> result.success(setLauncherIcon(DEFAULT_ICON_ID))
                else -> result.notImplemented()
            }
        }
    }

    private fun enterFocusMode(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return false
        val notificationManager = getSystemService(
            Context.NOTIFICATION_SERVICE
        ) as NotificationManager
        if (!notificationManager.isNotificationPolicyAccessGranted) return false

        if (focusModeActive) return true

        // Android 15+ exposes setInterruptionFilter through an app-owned
        // AutomaticZenRule for apps targeting the current SDK. ALL deactivates
        // that rule again on exit instead of overwriting the user's global
        // policy.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            notificationManager.setInterruptionFilter(
                NotificationManager.INTERRUPTION_FILTER_NONE
            )
            focusModeActive = true
            return true
        }

        if (previousInterruptionFilter == null) {
            previousInterruptionFilter = notificationManager.currentInterruptionFilter
        }
        notificationManager.setInterruptionFilter(
            NotificationManager.INTERRUPTION_FILTER_NONE
        )
        focusModeActive = true
        return true
    }

    private fun isNotificationPolicyAccessGranted(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return false
        val notificationManager = getSystemService(
            Context.NOTIFICATION_SERVICE
        ) as NotificationManager
        return notificationManager.isNotificationPolicyAccessGranted
    }

    private fun openNotificationPolicyAccessSettings() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return
        startActivity(Intent(Settings.ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS))
    }

    private fun exitFocusMode(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return false
        val notificationManager = getSystemService(
            Context.NOTIFICATION_SERVICE
        ) as NotificationManager
        if (!notificationManager.isNotificationPolicyAccessGranted) {
            previousInterruptionFilter = null
            focusModeActive = false
            return false
        }

        if (!focusModeActive) return true

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            notificationManager.setInterruptionFilter(
                NotificationManager.INTERRUPTION_FILTER_ALL
            )
            focusModeActive = false
            return true
        }

        val previous = previousInterruptionFilter ?: return false
        previousInterruptionFilter = null
        notificationManager.setInterruptionFilter(previous)
        focusModeActive = false
        return true
    }

    private fun currentLauncherIconId(): String {
        val stored = storedIconId()
        if (stored != null && isIconAliasEnabled(stored)) return stored
        val activeAlias = activeLauncherAlias()
        return when (activeAlias) {
            initialDefaultAlias,
            defaultCloneAlias -> DEFAULT_ICON_ID
            dayAlias -> "day"
            nightAlias -> "night"
            else -> stored ?: DEFAULT_ICON_ID
        }
    }

    private fun setLauncherIcon(iconId: String): Boolean {
        if (!launcherIconAliases.containsKey(iconId)) return false
        val packageManager = packageManager
        var originalStates: Map<String, Int> = emptyMap()
        var pendingCleanupBefore: Set<String> = emptySet()
        return try {
            pendingCleanupBefore = pendingLauncherAliasCleanup.toSet()
            originalStates = allLauncherAliases.associateWith { alias ->
                packageManager.getComponentEnabledSetting(componentFor(alias))
            }
            val currentAlias = activeLauncherAlias()
            val className = targetAliasFor(iconId, currentAlias)
            val target = componentFor(className)
            packageManager.setComponentEnabledSetting(
                target,
                PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                PackageManager.DONT_KILL_APP
            )
            allLauncherAliases
                .filter { it != className }
                .forEach { otherClassName ->
                    if (otherClassName == currentAlias) {
                        // Never change the enabled state of the alias that
                        // owns the current task while the app is visible.
                        pendingLauncherAliasCleanup.add(otherClassName)
                        return@forEach
                    }
                    // All alternate aliases are disabled in the manifest, so
                    // DEFAULT retires them without killing the activity. If
                    // this is the alias that owns the current task it was
                    // queued above and is cleaned up after onStop instead.
                    val state = if (otherClassName == initialDefaultAlias) {
                        PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                    } else {
                        PackageManager.COMPONENT_ENABLED_STATE_DEFAULT
                    }
                    packageManager.setComponentEnabledSetting(
                        componentFor(otherClassName),
                        state,
                        PackageManager.DONT_KILL_APP
                    )
                }
            if (!isIconAliasEnabled(iconId)) {
                rollbackLauncherIcon(originalStates, pendingCleanupBefore)
                return false
            }
            persistNativeIconId(iconId)
            true
        } catch (_: SecurityException) {
            rollbackLauncherIcon(originalStates, pendingCleanupBefore)
            false
        } catch (_: IllegalArgumentException) {
            rollbackLauncherIcon(originalStates, pendingCleanupBefore)
            false
        }
    }

    private fun rollbackLauncherIcon(
        originalStates: Map<String, Int>,
        pendingCleanupBefore: Set<String>,
    ) {
        pendingLauncherAliasCleanup.clear()
        pendingLauncherAliasCleanup.addAll(pendingCleanupBefore)
        originalStates.forEach { (alias, state) ->
            try {
                packageManager.setComponentEnabledSetting(
                    componentFor(alias),
                    state,
                    PackageManager.DONT_KILL_APP
                )
            } catch (_: SecurityException) {
                // Best effort. The Dart selection is still not persisted
                // because the native operation reported failure.
            } catch (_: IllegalArgumentException) {
                // Best effort. The Dart selection is still not persisted
                // because the native operation reported failure.
            }
        }
    }

    private fun activeLauncherAlias(): String? {
        val packageManager = packageManager
        // Prefer aliases explicitly enabled at runtime. This matters during
        // the short migration window where the original gold alias and the
        // newly selected alias are both enabled.
        val explicit = activeAliasCandidates.firstOrNull { className ->
            packageManager.getComponentEnabledSetting(
                componentFor(className)
            ) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        }
        if (explicit != null) return explicit

        // IconDefaultAlias is enabled by the manifest on a fresh install, so
        // DEFAULT means enabled only for that alias. Every other alias is
        // disabled by default and DEFAULT means inactive.
        return if (packageManager.getComponentEnabledSetting(
                componentFor(initialDefaultAlias)
            ) == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT
        ) {
            initialDefaultAlias
        } else {
            null
        }
    }

    private fun targetAliasFor(iconId: String, currentAlias: String?): String {
        if (iconId != DEFAULT_ICON_ID) return launcherIconAliases.getValue(iconId)
        // Never disable the alias that launched the current task when the
        // user returns to the gold icon. The clone is disabled by default and
        // can therefore be retired with DEFAULT on later changes.
        return if (currentAlias == null || currentAlias == initialDefaultAlias) {
            initialDefaultAlias
        } else {
            defaultCloneAlias
        }
    }

    private fun scheduleStaleLauncherAliasCleanup() {
        val stored = storedIconId() ?: return
        val pm = packageManager
        val desiredAlias = if (
            stored == DEFAULT_ICON_ID &&
            pm.getComponentEnabledSetting(
                componentFor(defaultCloneAlias)
            ) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        ) {
            defaultCloneAlias
        } else {
            launcherIconAliases[stored] ?: return
        }
        val desiredEnabled = pm.getComponentEnabledSetting(
            componentFor(desiredAlias)
        ) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED ||
            (desiredAlias == initialDefaultAlias &&
                pm.getComponentEnabledSetting(
                    componentFor(initialDefaultAlias)
                ) == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT)
        if (!desiredEnabled) return

        val initialEnabled = pm.getComponentEnabledSetting(
            componentFor(initialDefaultAlias)
        ) != PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        allLauncherAliases
            .filter { it != desiredAlias }
            .forEach { alias ->
                val enabled = pm.getComponentEnabledSetting(
                    componentFor(alias)
                ) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED ||
                    (alias == initialDefaultAlias && initialEnabled)
                if (enabled) pendingLauncherAliasCleanup.add(alias)
            }
    }

    private fun storedIconId(): String? {
        val value = getSharedPreferences(
            "FlutterSharedPreferences",
            Context.MODE_PRIVATE
        ).getString("flutter.app_icon", null)
        return value?.takeIf { launcherIconAliases.containsKey(it) }
    }

    private fun persistNativeIconId(iconId: String) {
        getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
            .edit()
            .putString("flutter.app_icon", iconId)
            .apply()
    }

    private fun componentFor(className: String): ComponentName =
        ComponentName(packageName, className)

    private fun isIconAliasEnabled(iconId: String): Boolean {
        val alias = if (
            iconId == DEFAULT_ICON_ID &&
            packageManager.getComponentEnabledSetting(componentFor(defaultCloneAlias)) ==
                PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        ) {
            defaultCloneAlias
        } else {
            launcherIconAliases[iconId]
        } ?: return false
        val state = packageManager.getComponentEnabledSetting(componentFor(alias))
        return state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED ||
            (alias == initialDefaultAlias &&
                state != PackageManager.COMPONENT_ENABLED_STATE_DISABLED)
    }

    private fun launcherAliasesAvailable(): Boolean {
        return allLauncherAliases.all { alias ->
            try {
                packageManager.getActivityInfo(
                    componentFor(alias),
                    PackageManager.MATCH_DISABLED_COMPONENTS,
                )
                true
            } catch (_: PackageManager.NameNotFoundException) {
                false
            } catch (_: SecurityException) {
                false
            }
        }
    }

    private val initialDefaultAlias: String
        get() = "$manifestNamespace.IconDefaultAlias"

    private val defaultCloneAlias: String
        get() = "$manifestNamespace.IconDefaultCloneAlias"

    private val dayAlias: String
        get() = "$manifestNamespace.IconDayAlias"

    private val nightAlias: String
        get() = "$manifestNamespace.IconNightAlias"

    private val manifestNamespace: String
        get() = "com.example.elder_brother"

    private val launcherIconAliases: Map<String, String>
        get() = linkedMapOf(
            "day" to dayAlias,
            "night" to nightAlias,
            DEFAULT_ICON_ID to initialDefaultAlias
        )

    private val allLauncherAliases: List<String>
        get() = listOf(initialDefaultAlias, defaultCloneAlias, dayAlias, nightAlias)

    private val activeAliasCandidates: List<String>
        get() = listOf(dayAlias, nightAlias, defaultCloneAlias, initialDefaultAlias)

    private fun isProbablyRooted(): Boolean {
        if (Build.TAGS?.contains("test-keys") == true) return true

        val rootIndicators = listOf(
            "/system/app/Superuser.apk",
            "/system/app/SuperSU.apk",
            "/system/xbin/su",
            "/system/bin/su",
            "/sbin/su",
            "/su/bin/su",
            "/data/local/bin/su",
            "/data/local/xbin/su",
            "/data/adb/magisk",
            "/sbin/.magisk"
        )
        return rootIndicators.any { path ->
            try {
                File(path).exists()
            } catch (_: SecurityException) {
                false
            }
        }
    }

    private fun isProbablyEmulator(): Boolean {
        val fingerprint = Build.FINGERPRINT.lowercase()
        val model = Build.MODEL.lowercase()
        val manufacturer = Build.MANUFACTURER.lowercase()
        val brand = Build.BRAND.lowercase()
        val device = Build.DEVICE.lowercase()
        val product = Build.PRODUCT.lowercase()
        val hardware = Build.HARDWARE.lowercase()

        return fingerprint.startsWith("generic") ||
            fingerprint.contains("emulator") ||
            fingerprint.contains("vbox") ||
            model.contains("google_sdk") ||
            model.contains("emulator") ||
            model.contains("android sdk built for") ||
            manufacturer.contains("genymotion") ||
            (brand.startsWith("generic") && device.startsWith("generic")) ||
            hardware.contains("goldfish") ||
            hardware.contains("ranchu") ||
            hardware.contains("vbox") ||
            product.contains("sdk_gphone") ||
            product.contains("simulator")
    }

    companion object {
        private const val DEFAULT_ICON_ID = "default"
    }
}
