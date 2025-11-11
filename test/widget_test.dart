// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:framework_app/shell/app_shell.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: AppShell(),
      ),
    );

    // Verify that our counter starts at 0.
    expect(find.text('현재 값: 0'), findsOneWidget);
    expect(find.text('현재 값: 1'), findsNothing);

    // Tap the CTA and settle async delay.
    await tester.tap(find.text('증가시키기'));
    await tester.pump(const Duration(milliseconds: 350));

    // Verify that our counter has incremented.
    expect(find.text('현재 값: 0'), findsNothing);
    expect(find.text('현재 값: 1'), findsOneWidget);
  });
}
