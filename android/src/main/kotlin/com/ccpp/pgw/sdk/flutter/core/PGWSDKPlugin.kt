package com.ccpp.pgw.sdk.flutter.core

import android.content.Context
import androidx.annotation.NonNull
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.BinaryMessenger

/** PGWSDKPlugin */
class PGWSDKPlugin: FlutterPlugin, ActivityAware {

  private lateinit var context: Context
  private lateinit var binaryMessenger: BinaryMessenger

  override fun onAttachedToEngine(@NonNull flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {

    this.context = flutterPluginBinding.applicationContext
    this.binaryMessenger = flutterPluginBinding.binaryMessenger
  }

  override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {

    PGWApi.setUp(binding.binaryMessenger, null)
    PGWHelperApi.setUp(binding.binaryMessenger, null)
  }

  override fun onAttachedToActivity(binding: ActivityPluginBinding) {

    PGWApi.setUp(this.binaryMessenger, PGWSDKFlutter(this.context))
    PGWHelperApi.setUp(this.binaryMessenger, PGWSDKHelperFlutter(binding.activity))
  }

  override fun onDetachedFromActivityForConfigChanges() { }

  override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {

    onAttachedToActivity(binding)
  }

  override fun onDetachedFromActivity() { }
}