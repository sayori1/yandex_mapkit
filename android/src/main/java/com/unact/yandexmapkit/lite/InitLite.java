package com.unact.yandexmapkit.lite;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.lifecycle.Lifecycle;

import com.unact.yandexmapkit.Init;
import com.yandex.mapkit.MapKitFactory;


import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.embedding.engine.plugins.lifecycle.FlutterLifecycleAdapter;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

public class InitLite extends Init {
  private static final String VIEW_TYPE = "yandex_mapkit/yandex_map";
  private static final String CHANNEL_ID = "yandex_mapkit/yandex_mapkit";

  @Nullable private Lifecycle lifecycle;
  @Nullable private String apiKey;

  public void onAttachedToEngine(FlutterPlugin.FlutterPluginBinding binding) {
    BinaryMessenger messenger = binding.getBinaryMessenger();
    new MethodChannel(messenger, CHANNEL_ID).setMethodCallHandler(
        (call, result) -> onMethodCall(binding, call, result)
    );
    binding.getPlatformViewRegistry().registerViewFactory(
        VIEW_TYPE,
        new YandexMapFactory(messenger, new LifecycleProvider())
    );
  }

  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    new MethodChannel(binding.getBinaryMessenger(), CHANNEL_ID).setMethodCallHandler(null);
  }

  protected void onInitialized(FlutterPlugin.FlutterPluginBinding binding) {}

  private void onMethodCall(
    FlutterPlugin.FlutterPluginBinding binding,
    MethodCall call,
    MethodChannel.Result result
  ) {
    if (!call.method.equals("initialize")) {
      result.notImplemented();
      return;
    }

    String newApiKey = call.argument("apiKey");

    if (newApiKey == null || newApiKey.isEmpty()) {
      result.error("invalid_api_key", "API key must not be empty", null);
      return;
    }

    if (apiKey == null) {
      MapKitFactory.setApiKey(newApiKey);
      MapKitFactory.initialize(binding.getApplicationContext());
      apiKey = newApiKey;

      if (lifecycle != null) {
        MapKitFactory.getInstance().onStart();
      }
    }

    onInitialized(binding);
    result.success(apiKey.equals(newApiKey));
  }

  public void onAttachedToActivity(@NonNull ActivityPluginBinding binding) {
    lifecycle = FlutterLifecycleAdapter.getActivityLifecycle(binding);
    if (apiKey != null) {
      MapKitFactory.getInstance().onStart();
    }
  }

  public void onDetachedFromActivityForConfigChanges() {
    onDetachedFromActivity();
  }

  public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding binding) {
    onAttachedToActivity(binding);
  }

  public void onDetachedFromActivity() {
    lifecycle = null;
    if (apiKey != null) {
      MapKitFactory.getInstance().onStop();
    }
  }

  public class LifecycleProvider {
    @Nullable
    public Lifecycle getLifecycle() {
      return lifecycle;
    }
  }
}
