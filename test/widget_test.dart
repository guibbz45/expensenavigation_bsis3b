// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expensenavigation_bsis3b/main.dart';

void main() {
  testWidgets('add and edit expense flows', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // home page shows start button
    expect(find.text('EXPENSETRACKER'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);

    // navigate to expenses
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    // initial dummy items are now visible
    expect(find.text('Kape'), findsOneWidget);
    expect(find.text('Niggas'), findsOneWidget);
    expect(find.text('Hoes'), findsOneWidget);

    // tap add button
    await tester.tap(find.byTooltip('Add Expense'));
    await tester.pumpAndSettle();

    // fill form
    expect(find.text('Add Expense'), findsOneWidget);
    await tester.enterText(find.bySemanticsLabel('Title'), 'Lunch');
    await tester.enterText(find.bySemanticsLabel('Amount'), '12.50');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // new item exists
    expect(find.text('Lunch'), findsOneWidget);
    expect(find.text('₱12.50'), findsOneWidget);

    // edit the first item (initially 'Kape')
    await tester.tap(find.text('Kape'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Expense'), findsOneWidget);
    await tester.enterText(find.bySemanticsLabel('Title'), 'Tea');
    await tester.enterText(find.bySemanticsLabel('Amount'), '4.00');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Tea'), findsOneWidget);
    expect(find.text('₱4.00'), findsOneWidget);
    expect(find.text('Kape'), findsNothing);
  });

  testWidgets('delete expense using button', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    // verify initial items
    expect(find.text('Kape'), findsOneWidget);

    // tap delete icon on first list tile
    await tester.tap(find.byTooltip('Delete').first);
    await tester.pumpAndSettle();

    // kape should be gone and snackbar shown
    expect(find.text('Kape'), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);
  });
}
