
import 'package:flutter_test/flutter_test.dart';
import 'package:vermirate_calculator/main.dart';

void main() {
  testWidgets('VermiRate Calculator launches successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const VermiRateApp());

    expect(find.text('Vermicompost Application Rate'), findsOneWidget);
    expect(find.text('Calculate Application Rate'), findsOneWidget);
  });
}
