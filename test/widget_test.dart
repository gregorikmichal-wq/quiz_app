import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/quiz.dart';

void main() {
  testWidgets('Quiz app start screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Quiz());

    // Verify that physics quiz title and start button are present
    expect(find.text('Fyzikálny Kvíz'), findsOneWidget);
    expect(find.text('Spustiť Kvíz'), findsOneWidget);
  });
}
