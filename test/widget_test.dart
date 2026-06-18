import 'package:flutter_test/flutter_test.dart';
import 'package:com_web/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {

    await tester.pumpWidget(
      const FutureSkillApp(),
    );

    expect(find.text('FUTURESKILL'), findsWidgets);
  });
}