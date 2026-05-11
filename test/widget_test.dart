import 'package:challenge_one_iq_test/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home screen renders quiz title and start button', (tester) async {
    await tester.pumpWidget(const QuizMasterApp());

    expect(find.text('Challenge 1: Flutter IQ Test'), findsOneWidget);
    expect(find.textContaining('Start'), findsOneWidget);
    expect(find.text('Group 5 • IQ Test App'), findsOneWidget);
  });
}
