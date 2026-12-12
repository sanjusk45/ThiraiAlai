import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thiraialai/navigation/bottom_bar/main_bottom_bar.dart';

import 'test_app.dart';

void main() {
  testWidgets('sign up makes a normal user, and an email works only once', (tester) async {
    Future<void> press(Finder f) async {
      await tester.ensureVisible(f);
      await settle(tester, 200);
      await tester.tap(f);
      await settle(tester, 1200);
    }

    Future<void> fill(String name, String email, String password) async {
      await tester.enterText(find.widgetWithText(TextFormField, 'Name'), name);
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), email);
      await tester.enterText(find.widgetWithText(TextFormField, 'Password').last, password);
      await press(find.text('Sign up'));
    }

    await openApp(tester);
    await press(find.text('New here? Sign up'));
    await fill('', 'kavi@mail', '123');
    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter a valid email'), findsOneWidget);
    expect(find.text('Use at least 6 characters'), findsOneWidget);

    await fill('Kavi', 'Kavi@example.com', 'secret1');
    expect(find.byType(MainBottomBar), findsOneWidget);
    expect(find.text('Dashboard'), findsNothing);
    await press(find.byTooltip('Profile'));
    expect(find.text('kavi@example.com'), findsOneWidget);
    await press(find.text('Log out'));

    // The same email is refused, and logging in with it works.
    await press(find.text('New here? Sign up'));
    await fill('Other', 'kavi@example.com', 'secret2');
    expect(find.text('This email already has an account'), findsOneWidget);
    await press(find.text('Have an account? Log in'));
    await tester.enterText(find.byType(TextField).first, 'kavi@example.com');
    await tester.enterText(find.byType(TextField).last, 'secret1');
    await press(find.text('Log in'));
    expect(find.byType(MainBottomBar), findsOneWidget);
    await press(find.byTooltip('Profile'));
    await press(find.text('Log out'));

    // The admin sees the new user.
    await signIn(tester, 'Admin');
    await press(find.byTooltip('Menu'));
    await press(find.text('Users').last);
    expect(find.text('kavi@example.com, User'), findsOneWidget);
  });
}
