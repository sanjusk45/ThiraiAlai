import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:thiraialai/state/movie_state.dart';
import 'package:thiraialai/user/notifications/widgets/notification_tile.dart';
import 'package:thiraialai/widgets/layout/notification_button.dart';

import 'test_app.dart';

void main() {
  testWidgets('the bell counts new titles until they are seen', (tester) async {
    await openApp(tester);
    await signIn(tester, 'User');
    final bell = find.byType(NotificationButton).hitTestable();
    Finder count(String n) => find.descendant(of: bell, matching: find.text(n)).hitTestable();

    // Clear whatever is new in the demo data.
    await tester.tap(bell);
    await settle(tester);
    expect(find.byType(NotificationTile), findsWidgets);
    await tester.pageBack();
    await settle(tester);

    final movies = tester.element(bell).read<MovieState>();
    await movies.publish(movies.all.last);
    final title = movies.all.first.title;
    await settle(tester);
    expect(count('1'), findsOneWidget);

    await tester.tap(bell);
    await settle(tester);
    expect(find.descendant(of: find.byType(NotificationTile).first, matching: find.text(title)), findsOneWidget);
    expect(find.text('New movie in ${movies.all.first.language}\nToday'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('New\$')), findsWidgets);
    await tester.pageBack();
    await settle(tester);
    expect(count('1'), findsNothing);

    // With the alert off the bell stays quiet.
    await tester.tap(find.text('Settings').last);
    await settle(tester);
    await tester.drag(find.text('Storage location'), const Offset(0, -500));
    await settle(tester, 200);
    await tester.tap(find.text('New movie alert'));
    await movies.publish(movies.all.last);
    await settle(tester);
    expect(count('1'), findsNothing);
  });
}
