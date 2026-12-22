import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_remid_me/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('app opens and saves a todo and calendar event', (tester) async {
    SharedPreferences.setMockInitialValues({});
    const notifications =
        MethodChannel('dexterous.com/flutter/local_notifications');
    notifications.setMockMethodCallHandler((call) async => true);
    try {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      expect(find.text('AppGravy Todo V1.0'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('ToDos'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      await tester.enterText(
          find.byType(TextField), 'Security upgrade smoke test');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList('list').single,
          contains('Security upgrade smoke test'));
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Events'));
      await tester.pumpAndSettle();
      expect(find.text('Create Event'), findsOneWidget);
      await tester.tap(find.widgetWithIcon(IconButton, Icons.add));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Calendar smoke test');
      await tester.tap(find.text('Save Event'));
      await tester.pumpAndSettle();
      expect(prefs.getString('events'), contains('Calendar smoke test'));
      expect(tester.takeException(), isNull);
    } finally {
      notifications.setMockMethodCallHandler(null);
    }
  });
}
