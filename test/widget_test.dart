import 'package:flutter_test/flutter_test.dart';

import 'package:steak_timer/main.dart';

void main() {
  testWidgets('shows home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SteakTimerApp());

    expect(find.text('STEAK TIMER'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
  });
}
