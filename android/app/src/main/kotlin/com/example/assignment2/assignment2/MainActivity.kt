package com.example.assignment2.assignment2

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import android.util.Log
import androidx.annotation.NonNull
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.assignment2/broadcast"
    private var methodChannel: MethodChannel? = null

    private var batteryReceiver: BroadcastReceiver? = null
    private var customBroadcastReceiver: BroadcastReceiver? = null

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        methodChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "sendCustomBroadcast" -> {
                    val message = call.argument<String>("message") ?: ""
                    sendCustomBroadcast(message)
                    result.success(null)
                }
                "registerBatteryReceiver" -> {
                    registerBatteryReceiver()
                    result.success(null)
                }
                "unregisterBatteryReceiver" -> {
                    unregisterBatteryReceiver()
                    result.success(null)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }

        // Register custom broadcast receiver dynamically when app starts
        registerCustomBroadcastReceiver()
    }

    private fun sendCustomBroadcast(message: String) {
        val intent = Intent("com.example.assignment2.CUSTOM_BROADCAST")
        intent.setPackage(packageName)
        intent.putExtra("message", message)
        Log.d("BroadcastDebug", "Sending custom broadcast: $message")
        sendBroadcast(intent)
    }

    private fun registerCustomBroadcastReceiver() {
        if (customBroadcastReceiver == null) {
            customBroadcastReceiver = object : BroadcastReceiver() {
                override fun onReceive(context: Context?, intent: Intent?) {
                    if (intent != null && "com.example.assignment2.CUSTOM_BROADCAST" == intent.action) {
                        val message = intent.getStringExtra("message") ?: ""
                        runOnUiThread {
                            methodChannel?.invokeMethod("onCustomBroadcastReceived", mapOf("message" to message))
                        }
                    }
                }
            }
            val filter = IntentFilter("com.example.assignment2.CUSTOM_BROADCAST")
            ContextCompat.registerReceiver(
                this,
                customBroadcastReceiver,
                filter,
                ContextCompat.RECEIVER_EXPORTED
            )
        }
    }

    private fun registerBatteryReceiver() {
        if (batteryReceiver == null) {
            batteryReceiver = object : BroadcastReceiver() {
                override fun onReceive(context: Context?, intent: Intent?) {
                    if (intent != null && Intent.ACTION_BATTERY_CHANGED == intent.action) {
                        val level = intent.getIntExtra(BatteryManager.EXTRA_LEVEL, -1)
                        val scale = intent.getIntExtra(BatteryManager.EXTRA_SCALE, -1)
                        val percentage = if (level >= 0 && scale > 0) {
                            (level * 100) / scale
                        } else {
                            -1
                        }
                        runOnUiThread {
                            methodChannel?.invokeMethod("onBatteryChanged", mapOf("percentage" to percentage))
                        }
                    }
                }
            }
            val filter = IntentFilter(Intent.ACTION_BATTERY_CHANGED)
            ContextCompat.registerReceiver(
                this,
                batteryReceiver,
                filter,
                ContextCompat.RECEIVER_EXPORTED
            )
        }
    }

    private fun unregisterBatteryReceiver() {
        batteryReceiver?.let {
            unregisterReceiver(it)
            batteryReceiver = null
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        customBroadcastReceiver?.let {
            unregisterReceiver(it)
            customBroadcastReceiver = null
        }
        unregisterBatteryReceiver()
    }
}
