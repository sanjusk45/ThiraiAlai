import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/storage/local_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ThiraiAlaiApp(store: await LocalStore.open()));
}
