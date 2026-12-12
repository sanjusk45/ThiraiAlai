import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_app.dart';

void main() {
  testWidgets('settings control downloads', (tester) async {
    final network = FakeNetwork();
    await openApp(tester, network: network);
    await signIn(tester, 'User');
    await tester.tap(find.text('Settings').last);
    await settle(tester);
    await tester.tap(find.text('480p'));
    await tester.tap(find.text('Download on Wi-Fi only'));
    await settle(tester, 300);

    // Mobile data: refused.
    network.wifi = false;
    await tester.tap(find.text('Home').last);
    await settle(tester, 300);
    await tester.tap(find.text('Get').first);
    await settle(tester, 300);
    expect(find.textContaining('Connect to Wi-Fi'), findsOneWidget);

    // Wi-Fi: Get starts the default quality without opening the details.
    network.wifi = true;
    await tester.tap(find.text('Get').first);
    await settle(tester, 1500);
    expect(find.text('Storyline'), findsNothing);

    // Losing Wi-Fi pauses it.
    network.change(false);
    await settle(tester, 300);
    await tester.tap(find.text('Downloads').last);
    await settle(tester);
    expect(find.textContaining('Paused at'), findsOneWidget);

    await tester.tap(find.text('Settings').last);
    await settle(tester);
    final deleteAll = find.text('Delete all downloads');
    await tester.scrollUntilVisible(deleteAll, 200, scrollable: find.byType(Scrollable).last);
    await tester.ensureVisible(find.text('Clear image and API cache'));
    await settle(tester, 200);
    await tester.tap(find.text('Clear image and API cache'));
    await settle(tester, 300);
    expect(find.textContaining('cache 0 MB'), findsOneWidget);
    await settle(tester, 3000); // snack bar leaves
    await tester.ensureVisible(deleteAll);
    await settle(tester, 200);
    await tester.tap(deleteAll);
    await settle(tester);
    await tester.tap(find.text('Delete all'));
    await settle(tester);
    expect(find.text('0 MB used by Thirai Alai'), findsOneWidget);
  });
}
