import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:in_class_01_tabs/main.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('walk through all four tabs', (tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle();
    await binding.takeScreenshot('tab1_text');

    await tester.tap(find.text('Show Alert'));
    await tester.pumpAndSettle();
    await binding.takeScreenshot('tab1_alert_dialog');
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Image'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Preston');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    // give the network image time to load
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await binding.takeScreenshot('tab2_image_input');

    await tester.tap(find.text('Button'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Click me'));
    await tester.pump(const Duration(milliseconds: 600));
    await binding.takeScreenshot('tab3_snackbar');
    await tester.pumpAndSettle(const Duration(seconds: 5));

    await tester.tap(find.text('List'));
    await tester.pumpAndSettle();
    expect(find.byType(Card), findsWidgets);
    await binding.takeScreenshot('tab4_list_cards');
  });
}
