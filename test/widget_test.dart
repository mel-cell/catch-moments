import 'package:flutter_test/flutter_test.dart';
import 'package:catchmoment/main.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const CatchmomentApp());
    expect(find.text('Catchmoment'), findsOneWidget);
  });
}
