part of '../yandex_mapkit.dart';

abstract final class YandexMapkit {
  static const String _channelName = 'yandex_mapkit/yandex_mapkit';
  static const MethodChannel _channel = MethodChannel(_channelName);

  static final ValueNotifier<bool> _initialized = ValueNotifier(false);

  static ValueListenable<bool> get initialized => _initialized;

  static Future<bool> initialize({required String apiKey}) async {
    final applied = await _channel.invokeMethod<bool>('initialize', {'apiKey': apiKey});

    _initialized.value = true;

    return applied!;
  }
}
