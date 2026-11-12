import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:in_class_01_tabs/main.dart';

void main() {
  testWidgets('shows 4 tabs and the alert dialog works', (tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.byType(Tab), findsNWidgets(4));
    expect(find.text('Welcome to Text'), findsOneWidget);

    await tester.tap(find.text('Show Alert'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('Button tab shows a SnackBar', (tester) async {
    await tester.pumpWidget(MyApp());
    await tester.tap(find.text('Button'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Click me'));
    await tester.pump();
    expect(find.text('Button pressed in Button tab!'), findsOneWidget);
  });

  testWidgets('List tab shows Cards', (tester) async {
    await tester.pumpWidget(MyApp());
    await tester.tap(find.text('List'));
    await tester.pumpAndSettle();
    expect(find.byType(Card), findsWidgets);
  });
}
