import 'package:flutter_test/flutter_test.dart';
import 'package:night_millionaire/main.dart';

void main() {
  testWidgets('App renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const NightMillionaireApp());
    expect(find.text('Night Millionaire'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
