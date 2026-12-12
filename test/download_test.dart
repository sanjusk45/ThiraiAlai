import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thiraialai/models/movie/movie_quality.dart';

import 'test_app.dart';

void main() {
  test('file size text', () {
    expect(MovieQuality.parseSizeMb('480 MB'), 480);
    expect(MovieQuality.parseSizeMb('1.5gb'), 1536);
    for (final bad in ['', '1.4', 'GB', '0 MB', 'big']) {
      expect(MovieQuality.parseSizeMb(bad), isNull, reason: bad);
    }
  });

  testWidgets('bookmark shows in My List and download in Downloads', (tester) async {
    await openApp(tester);
    await signIn(tester, 'User');
    await tester.tap(find.text('Get').first);
    await settle(tester);
    expect(find.text('Storyline'), findsOneWidget);

    await tester.tap(find.text('Add to My List'));
    await settle(tester, 300);
    expect(find.text('In My List'), findsOneWidget);

    await tester.ensureVisible(find.text('Download').first);
    await settle(tester, 200);
    await tester.tap(find.text('Download').first);
    await settle(tester, 2000);
    expect(find.textContaining('%'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('Back'));
    await settle(tester, 5000); // snack bar leaves
    await tester.tap(find.byTooltip('Back'));
    await settle(tester);
    await tester.tap(find.text('My List').last);
    await settle(tester);
    expect(find.text('Kadal Osai'), findsWidgets);
    expect(find.byType(Tab), findsNothing);
    await tester.tap(find.text('Downloads').last);
    await settle(tester, 1500);
    expect(find.byType(LinearProgressIndicator), findsWidgets);
    await settle(tester, 6000);
    expect(find.text('Downloaded'), findsWidgets);
  });
}
