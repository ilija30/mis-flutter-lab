import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/utils/date_utils.dart';
import 'package:flutter_application_1/widgets/exam_card.dart';

void main() {
  testWidgets('List screen shows title, cards and count badge', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp());
    await tester.pumpAndSettle();

    expect(find.text('Распоред за испити - 222125'), findsOneWidget);
    expect(find.byType(ExamCard), findsWidgets);
    expect(find.text('Вкупно испити: 12'), findsOneWidget);
  });

  testWidgets('Tapping a card opens the detail screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(ExamCard).first);
    await tester.pumpAndSettle();

    expect(find.text('Детали за испит'), findsOneWidget);
    expect(find.text('Преостанато време', skipOffstage: false), findsOneWidget);
  });

  test('formatTimeLeft uses "X дена, Y часа" format', () {
    final now = DateTime(2026, 12, 13, 10, 0);
    expect(
      formatTimeLeft(DateTime(2026, 12, 25, 15, 0), now: now),
      '12 дена, 5 часа',
    );
    expect(
      formatTimeLeft(DateTime(2026, 12, 1), now: now),
      'Испитот е поминат',
    );
  });
}
