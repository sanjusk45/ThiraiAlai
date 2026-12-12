import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thiraialai/navigation/bottom_bar/main_bottom_bar.dart';

import 'test_app.dart';

void main() {
  testWidgets('admin adds a web series and downloads an episode in the user app', (tester) async {
    Future<void> press(Finder f) async {
      await tester.ensureVisible(f);
      await settle(tester, 300);
      await tester.tap(f);
      await settle(tester);
    }

    await openApp(tester);
    await signIn(tester, 'Admin');
    await press(find.byTooltip('Menu'));
    await press(find.text('Add Web Series').last);
    await tester.enterText(find.widgetWithText(TextField, 'Web series name'), 'camin');
    await settle(tester);
    await press(find.text('Caminandes'));
    for (final n in [1, 2]) {
      await press(find.text('Add episode'));
      expect(find.text('$n'), findsWidgets, reason: 'the next episode number is suggested');
      await press(find.text('Save episode'));
      expect(find.text('S1 E$n'), findsOneWidget);
      await press(find.text('Add quality').last);
      await tester.enterText(find.byType(TextFormField).first, '90 MB');
      await tester.enterText(find.byType(TextFormField).last, 'https://example.com/e$n.mp4');
      await press(find.text('Add'));
    }
    await press(find.byType(CheckboxListTile));
    await press(find.text('Publish'));
    expect(find.textContaining('2 episodes'), findsWidgets);

    await press(find.byTooltip('Menu'));
    await press(find.text('User app'));
    expect(find.text('Web series'), findsWidgets);
    await settle(tester, 4500); // snack bar leaves
    await press(find.text('Caminandes').last);
    expect(find.text('Episodes'), findsOneWidget);
    await press(find.text('2. Episode 2'));
    await press(find.text('Download'));
    await press(find.byTooltip('Back'));
    await press(find.text('Downloads').last);
    expect(find.text('Caminandes S1 E2'), findsOneWidget);
    await settle(tester, 2500);

    await press(find.text('Dashboard').last);
    expect(find.byType(MainBottomBar), findsNothing);
    expect(find.text('Recently added'), findsOneWidget);
  });
}
