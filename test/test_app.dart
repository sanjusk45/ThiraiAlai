import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thiraialai/app.dart';
import 'package:thiraialai/services/network/network_service.dart';
import 'package:thiraialai/services/storage/local_store.dart';

class FakeNetwork implements NetworkService {
  final _changes = StreamController<bool>.broadcast();
  bool wifi = true;

  void change(bool value) {
    wifi = value;
    _changes.add(value);
  }

  @override
  Future<bool> isOnWifi() async => wifi;

  @override
  Stream<bool> get wifiChanges => _changes.stream;
}

/// Opens the app on a phone-size screen and waits for the splash to finish.
Future<void> openApp(WidgetTester tester, {FakeNetwork? network}) async {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  await tester.pumpWidget(ThiraiAlaiApp(store: await LocalStore.open(), network: network ?? FakeNetwork()));
  await settle(tester, 4500);
}

/// pumpAndSettle cannot be used: the Home banner moves forever.
Future<void> settle(WidgetTester tester, [int ms = 900]) async {
  for (var t = 0; t < ms; t += 50) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Signs in with a demo button ("User" or "Admin").
Future<void> signIn(WidgetTester tester, String who) async {
  await tester.ensureVisible(find.text(who));
  await tester.tap(find.text(who));
  await settle(tester, 1200);
}
