import CoreLocation
import Flutter
import UIKit
import YandexMapsMobile

public class InitFull: InitLite {
  override class func onInitialized(with registrar: FlutterPluginRegistrar) {
    YandexSearch.register(with: registrar)
    YandexSuggest.register(with: registrar)
    YandexDriving.register(with: registrar)
    YandexBicycle.register(with: registrar)
    YandexPedestrian.register(with: registrar)
  }
}
