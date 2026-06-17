import 'package:flutter_test/flutter_test.dart';
import 'package:gizigo/app/app.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:gizigo/core/services/local_storage_service.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await LocalStorageService.init();
  });

  testWidgets('GiziGoApp smoke test — renders splash', (WidgetTester tester) async {
    await tester.pumpWidget(const GiziGoApp());

    // Verify GiziGo logo text appears on splash screen
    expect(find.text('GiziGo'), findsOneWidget);

    // Let the splash screen timer complete to avoid pending timer exception
    await tester.pump(const Duration(seconds: 3));
  });
}
