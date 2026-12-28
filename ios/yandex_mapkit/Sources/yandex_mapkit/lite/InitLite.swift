import CoreLocation
import Flutter
import UIKit
import YandexMapsMobile

public class InitLite: Init {
  private static var apiKey: String?

  public class func register(with registrar: FlutterPluginRegistrar) {
    registrar.register(
      YandexMapFactory(registrar: registrar),
      withId: "yandex_mapkit/yandex_map"
    )

    let channel = FlutterMethodChannel(
      name: "yandex_mapkit/yandex_mapkit",
      binaryMessenger: registrar.messenger()
    )

    channel.setMethodCallHandler { call, result in
      guard call.method == "initialize" else {
        result(FlutterMethodNotImplemented)
        return
      }

      let arguments = call.arguments as? [String: Any]

      guard let newApiKey = arguments?["apiKey"] as? String, !newApiKey.isEmpty else {
        result(FlutterError(code: "invalid_api_key", message: "API key must not be empty", details: nil))
        return
      }

      if apiKey == nil {
        YMKMapKit.setApiKey(newApiKey)
        YMKMapKit.sharedInstance().onStart()
        apiKey = newApiKey
      }

      onInitialized(with: registrar)
      result(apiKey == newApiKey)
    }
  }

  class func onInitialized(with registrar: FlutterPluginRegistrar) {}
}
