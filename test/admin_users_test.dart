import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thiraialai/navigation/bottom_bar/main_bottom_bar.dart';

import 'test_app.dart';

void main() {
  testWidgets('a new user can log in until blocked', (tester) async {
    Future<void> openUsers() async {
      await tester.tap(find.byTooltip('Menu'));
      await settle(tester);
      await tester.tap(find.text('Users').last);
      await settle(tester);
    }

    Future<void> logOut() async {
      await tester.tap(find.byTooltip('Menu'));
      await settle(tester);
      await tester.tap(find.text('Log out'));
      await settle(tester);
    }

    Future<void> logIn() async {
      await tester.enterText(find.byType(TextField).first, 'kumar');
      await tester.enterText(find.byType(TextField).last, 'secret1');
      await tester.tap(find.text('Log in'));
      await settle(tester, 1200);
    }

    await openApp(tester);
    await signIn(tester, 'Admin');
    await openUsers();
    await tester.tap(find.text('Add user'));
    await settle(tester);
    await tester.enterText(find.byType(TextFormField).at(0), 'Kumar');
    await tester.enterText(find.byType(TextFormField).at(1), 'admin');
    await tester.enterText(find.byType(TextFormField).at(2), 'secret1');
    await tester.tap(find.text('Save user'));
    await settle(tester, 300);
    expect(find.text('This username is already used'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(1), 'kumar');
    await tester.tap(find.text('Save user'));
    await settle(tester);
    expect(find.text('@kumar, User'), findsOneWidget);
    expect(find.byTooltip('Block admin'), findsNothing);

    await logOut();
    await logIn();
    expect(find.byType(MainBottomBar), findsOneWidget);
    await tester.tap(find.text('Settings').last);
    await settle(tester);
    await tester.scrollUntilVisible(find.text('Log out'), 200, scrollable: find.byType(Scrollable).last);
    await tester.ensureVisible(find.text('Log out'));
    await settle(tester, 200);
    await tester.tap(find.text('Log out'));
    await settle(tester);

    await signIn(tester, 'Admin');
    await openUsers();
    await tester.tap(find.byTooltip('Block kumar'));
    await settle(tester, 300);
    expect(find.text('@kumar, Blocked'), findsOneWidget);
    await logOut();
    await logIn();
    expect(find.byType(MainBottomBar), findsNothing);
    expect(find.textContaining('Wrong username or password'), findsOneWidget);
  });
}
