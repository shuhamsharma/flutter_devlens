import 'package:flutter_test/flutter_test.dart';
import 'package:example/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DevLensShowcaseApp());

    // Verify that our dashboard title is present.
    expect(find.text('DevLens Deluxe'), findsOneWidget);
  });
}
