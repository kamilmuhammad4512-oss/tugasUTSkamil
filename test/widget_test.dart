import 'package:flutter_test/flutter_test.dart';

import 'package:skor_bola/main.dart';

void main() {
  testWidgets('shows splash and app shell flow', (tester) async {
    await tester.pumpWidget(const GoalPulseApp());

    expect(find.text('GoalPulse'), findsOneWidget);
  });
}
