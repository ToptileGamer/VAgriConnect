import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Local persistence. App state is snapshotted as JSON under one key; the
/// demo runs entirely on-device.
class LocalStore {
  LocalStore(this._prefs);

  final SharedPreferences _prefs;
  static const _stateKey = 'vaagriconnect_state_v1';

  Map<String, Object?> load() {
    final raw = _prefs.getString(_stateKey);
    if (raw == null) return {};
    try {
      return Map<String, Object?>.from(jsonDecode(raw) as Map<String, Object?>);
    } on FormatException {
      return {};
    }
  }

  Future<void> save(Map<String, Object?> state) =>
      _prefs.setString(_stateKey, jsonEncode(state));
}
