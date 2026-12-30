import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Reads and writes a list of string rows, the format every list is saved in.
class ListStorage {
  ListStorage(this.prefs, this.key);

  final SharedPreferences prefs;
  final String key;

  List<List<String>> read() {
    final saved = prefs.getString(key);
    if (saved == null) return [];
    return [
      for (final row in jsonDecode(saved) as List) List<String>.from(row),
    ];
  }

  Future<void> write(List<List<String>> rows) =>
      prefs.setString(key, jsonEncode(rows));
}
