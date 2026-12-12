import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_app.dart';

void main() {
  testWidgets('admin adds a movie from the side menu and it reaches Home', (tester) async {
    await openApp(tester);
    await signIn(tester, 'Admin');
    expect(find.text('Recently added'), findsOneWidget, reason: 'login opens the Dashboard');
    expect(find.text('Admin Studio'), findsNothing);
    await tester.tap(find.byTooltip('Menu'));
    await settle(tester);
    expect(find.text('Admin Studio'), findsOneWidget);

    await tester.tap(find.text('Add Movie').last);
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Movie name'), 'sintel');
    await settle(tester);
    await tester.tap(find.text('Sintel'));
    await settle(tester);
    expect(find.textContaining('Released 27 Sep 2010'), findsOneWidget);

    await tester.ensureVisible(find.text('Add quality'));
    await settle(tester, 200);
    await tester.tap(find.text('Add quality'));
    await settle(tester);
    await tester.tap(find.text('Add'));
    await settle(tester, 300);
    expect(find.text('Write it like 480 MB or 1.4 GB'), findsOneWidget);
    expect(find.text('Paste a full link that starts with https://'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, '1.4 gb');
    await tester.enterText(find.byType(TextFormField).last, 'https://example.com/sintel.mp4');
    await tester.tap(find.text('Add'));
    await settle(tester);
    expect(find.text('1.4 GB, Tamil'), findsOneWidget);

    await tester.ensureVisible(find.byType(CheckboxListTile));
    await settle(tester, 200);
    await tester.tap(find.byType(CheckboxListTile));
    await settle(tester, 200);
    await tester.ensureVisible(find.text('Publish'));
    await settle(tester, 200);
    await tester.tap(find.text('Publish'));
    await settle(tester);

    await tester.tap(find.byTooltip('Menu'));
    await settle(tester);
    expect(find.text('Settings'), findsNothing);
    await tester.tap(find.text('User app'));
    await settle(tester);
    expect(find.text('Sintel'), findsWidgets);
  });
}
