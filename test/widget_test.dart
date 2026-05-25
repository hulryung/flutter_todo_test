import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_todo_test/main.dart';

void main() {
  testWidgets('add and toggle a todo', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    await tester.enterText(find.byType(TextField), 'buy milk');
    await tester.tap(find.text('추가'));
    await tester.pumpAndSettle();

    expect(find.text('buy milk'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(find.text('Todo  ·  남은 항목 0'), findsOneWidget);
  });
}
