import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Where the app state keeps its snapshot between launches.
abstract interface class AppStorage {
  Map<String, dynamic>? read();

  Future<void> write(Map<String, dynamic> data);
}

/// Stores the snapshot as one JSON string in the platform preferences.
class PrefsStorage implements AppStorage {
  PrefsStorage(this._prefs);

  static const _key = 'mkulima.state.v1';

  final SharedPreferences _prefs;

  static Future<PrefsStorage> open() async =>
      PrefsStorage(await SharedPreferences.getInstance());

  @override
  Map<String, dynamic>? read() {
    final raw = _prefs.getString(_key);
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } on Object {
      return null;
    }
  }

  @override
  Future<void> write(Map<String, dynamic> data) async {
    await _prefs.setString(_key, jsonEncode(data));
  }
}
