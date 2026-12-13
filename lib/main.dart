import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/state/app_state.dart';
import 'data/services/app_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppStorage? storage;
  try {
    storage = await PrefsStorage.open();
  } on Object catch (error) {
    // Still usable without storage; changes last until the app closes.
    debugPrint('Storage unavailable: $error');
  }
  runApp(MkulimaApp(state: AppState(storage: storage)));
}
