import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

void main() {
  testWidgets('map view is created only after the key is applied', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <MethodCall>[];
    var fail = true;
    messenger.setMockMethodCallHandler(const MethodChannel('yandex_mapkit/yandex_mapkit'), (call) async {
      calls.add(call);
      if (fail) throw PlatformException(code: 'invalid_api_key');
      return true;
    });
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (_) async => null);

    await tester.pumpWidget(const Directionality(textDirection: TextDirection.ltr, child: YandexMap()));
    expect(find.byType(UiKitView), findsNothing);

    await expectLater(YandexMapkit.initialize(apiKey: ''), throwsA(isA<PlatformException>()));
    await tester.pump();
    expect(find.byType(UiKitView), findsNothing);

    await tester.pumpWidget(
      const Directionality(textDirection: TextDirection.ltr, child: YandexMap(nightModeEnabled: true)),
    );

    fail = false;
    expect(await YandexMapkit.initialize(apiKey: 'key'), isTrue);
    await tester.pump();

    expect(calls.last.arguments, {'apiKey': 'key'});
    final view = tester.widget<UiKitView>(find.byType(UiKitView));
    final options = (view.creationParams as Map)['mapOptions'] as Map;
    expect(options['nightModeEnabled'], isTrue);
    debugDefaultTargetPlatformOverride = null;
  });
}
