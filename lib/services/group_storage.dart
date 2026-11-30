import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/study_group.dart';

/// Saves and loads the list of groups with shared_preferences.
class GroupStorage {
  static const String _key = 'study_groups';

  /// Returns null if nothing has been saved yet (first launch) or the
  /// saved data is unreadable.
  Future<List<StudyGroup>?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => StudyGroup.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> save(List<StudyGroup> groups) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(groups.map((g) => g.toJson()).toList());
    await prefs.setString(_key, raw);
  }
}
