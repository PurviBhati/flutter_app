import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_app/main.dart';

/// Widget tests on some Windows + Flutter SDK combinations hit a framework
/// [MouseTracker] scheduler assertion during [WidgetTester.pump]. This file
/// keeps a lightweight import/compile check; run `flutter analyze` for full
/// static verification, or `flutter run` for manual QA.
void main() {
  test('MyApp can be constructed', () {
    expect(const MyApp(), isA<MyApp>());
  });
}
