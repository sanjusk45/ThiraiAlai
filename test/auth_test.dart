import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thiraialai/navigation/bottom_bar/bottom_bar_item.dart';
import 'package:thiraialai/navigation/bottom_bar/main_bottom_bar.dart';

import 'test_app.dart';

void main() {
  testWidgets('wrong password is refused', (tester) async {
    await openApp(tester);
    await tester.enterText(find.byType(TextField).first, 'admin');
    await tester.enterText(find.byType(TextField).last, 'nope');
    await tester.tap(find.text('Log in'));
    await settle(tester);
    expect(find.textContaining('Wrong username or password'), findsOneWidget);
    expect(find.byType(MainBottomBar), findsNothing);
  });

  testWidgets('user gets five tabs, no admin menu, and can log out', (tester) async {
    await openApp(tester);
    await signIn(tester, 'User');
    expect(find.byType(BottomBarItem), findsNWidgets(5));
    await tester.tap(find.text('Settings').last);
    await settle(tester);
    expect(find.text('Default download quality'), findsOneWidget);
    expect(find.text('Admin Studio'), findsNothing);
    await tester.scrollUntilVisible(find.text('Log out'), 200, scrollable: find.byType(Scrollable).last);
    await tester.ensureVisible(find.text('Log out'));
    await settle(tester, 200);
    await tester.tap(find.text('Log out'));
    await settle(tester);
    expect(find.text('Log in'), findsOneWidget);
  });
}
