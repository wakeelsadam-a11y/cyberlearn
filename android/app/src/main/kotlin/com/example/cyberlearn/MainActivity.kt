package com.example.cyberlearn

import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "cyberlearn/termux"
    private val termuxPackage = "com.termux"
    private val runPermission = "com.termux.permission.RUN_COMMAND"
    private var pendingPermissionResult: MethodChannel.Result? = null
    private val runPermissionRequestCode = 5107

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isTermuxInstalled" -> result.success(isTermuxInstalled())
                    "hasRunPermission" -> result.success(
                        checkSelfPermission(runPermission) == PackageManager.PERMISSION_GRANTED
                    )
                    "requestRunPermission" -> {
                        if (checkSelfPermission(runPermission) == PackageManager.PERMISSION_GRANTED) {
                            result.success(true)
                        } else {
                            pendingPermissionResult = result
                            requestPermissions(arrayOf(runPermission), runPermissionRequestCode)
                        }
                    }
                    "openTermux" -> {
                        try {
                            val launch = packageManager.getLaunchIntentForPackage(termuxPackage)
                            if (launch == null) result.success(false)
                            else { startActivity(launch); result.success(true) }
                        } catch (e: Exception) { result.error("OPEN_FAILED", e.message, null) }
                    }
                    "runTool" -> {
                        val tool = call.argument<String>("tool") ?: ""
                        val target = call.argument<String>("target") ?: ""
                        runTool(tool, target, result)
                    }
                    else -> result.notImplemented()
                }
            }
    }


    @Deprecated("Deprecated in Android API; retained for permission callback compatibility")
    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == runPermissionRequestCode) {
            val granted = grantResults.isNotEmpty() &&
                grantResults[0] == PackageManager.PERMISSION_GRANTED
            pendingPermissionResult?.success(granted)
            pendingPermissionResult = null
        }
    }

    private fun isTermuxInstalled(): Boolean = try {
        packageManager.getPackageInfo(termuxPackage, 0)
        true
    } catch (_: Exception) { false }

    private fun runTool(tool: String, target: String, result: MethodChannel.Result) {
        if (!isTermuxInstalled()) {
            result.success(mapOf("ok" to false, "message" to "Termux غير مثبت. ثبّت Termux أولاً."))
            return
        }
        if (checkSelfPermission(runPermission) != PackageManager.PERMISSION_GRANTED) {
            result.success(mapOf("ok" to false, "message" to "امنح CyberLearn صلاحية Run commands in Termux من إعدادات التطبيقات."))
            return
        }

        val prefix = "/data/data/com.termux/files/usr/bin/"
        val commandPath: String
        val args: Array<String>
        val workdir = "/data/data/com.termux/files/home"

        when (tool) {
            "Nmap" -> {
                if (!isPrivateIpv4(target)) {
                    result.success(mapOf("ok" to false, "message" to "أدخل عنوان IPv4 خاصاً تملكه أو لديك تصريح بفحصه (10.x، 172.16-31.x، 192.168.x، أو 127.x)."))
                    return
                }
                commandPath = prefix + "nmap"
                args = arrayOf("-sV", "-T3", "--top-ports", "100", target)
            }
            "Wireshark" -> { commandPath = prefix + "tshark"; args = arrayOf("-v") }
            "John the Ripper" -> { commandPath = prefix + "john"; args = arrayOf("--test") }
            "Metasploit" -> { commandPath = prefix + "msfconsole"; args = arrayOf("-q") }
            "Kali Linux" -> { commandPath = prefix + "proot-distro"; args = arrayOf("login", "kali") }
            "Aircrack-ng" -> { commandPath = prefix + "aircrack-ng"; args = arrayOf("--help") }
            else -> {
                result.success(mapOf("ok" to false, "message" to "هذه الأداة لا تعمل محلياً على Android عبر Termux. افتح مواد التدريب أو استخدم حاسوباً مناسباً."))
                return
            }
        }

        try {
            val intent = Intent("com.termux.RUN_COMMAND").apply {
                component = ComponentName(termuxPackage, "com.termux.app.RunCommandService")
                putExtra("com.termux.RUN_COMMAND_PATH", commandPath)
                putExtra("com.termux.RUN_COMMAND_ARGUMENTS", args)
                putExtra("com.termux.RUN_COMMAND_WORKDIR", workdir)
                putExtra("com.termux.RUN_COMMAND_BACKGROUND", false)
                // "0" is Termux' documented action to switch to the new session.
                putExtra("com.termux.RUN_COMMAND_SESSION_ACTION", "0")
                putExtra("com.termux.RUN_COMMAND_COMMAND_LABEL", "CyberLearn • $tool")
                putExtra("com.termux.RUN_COMMAND_COMMAND_DESCRIPTION", "تم تشغيل الطلب من CyberLearn")
            }
            // RUN_COMMAND foreground sessions display their output in Termux.
            // This call acknowledges dispatch; it does not return scan output to Flutter.
            startService(intent)
            result.success(mapOf("ok" to true, "message" to "تم إرسال أمر $tool إلى Termux. انتقل إلى Termux لمشاهدة جلسة التنفيذ والنتيجة. إذا لم تظهر الجلسة، راجع إذن RUN_COMMAND وإعداد allow-external-apps."))
        } catch (e: SecurityException) {
            result.success(mapOf("ok" to false, "message" to "رفض Android/Termux بدء الخدمة: ${e.message ?: "تحقق من إذن RUN_COMMAND وإعداد allow-external-apps"}"))
        } catch (e: Exception) {
            result.success(mapOf("ok" to false, "message" to (e.message ?: "تعذر تشغيل الأداة.")))
        }
    }

    private fun isPrivateIpv4(value: String): Boolean {
        val parts = value.trim().split(".")
        if (parts.size != 4) return false
        val octets = parts.map { it.toIntOrNull() ?: return false }
        if (octets.any { it !in 0..255 }) return false
        return octets[0] == 10 || octets[0] == 127 ||
            (octets[0] == 192 && octets[1] == 168) ||
            (octets[0] == 172 && octets[1] in 16..31)
    }
}
