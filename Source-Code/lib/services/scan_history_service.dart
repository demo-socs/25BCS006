import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/scan_history_entry.dart';

/// Persists plant scan history locally using [SharedPreferences].
class ScanHistoryService {
  static const String _storageKey = 'plant_scan_history';

  Future<List<ScanHistoryEntry>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.trim().isEmpty) return const [];

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List<Object?>) return const [];
      return decoded
          .whereType<Map<String, Object?>>()
          .map(ScanHistoryEntry.fromJson)
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> _saveHistory(List<ScanHistoryEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(entries.map((e) => e.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  Future<List<ScanHistoryEntry>> addEntry(ScanHistoryEntry entry) async {
    final current = List<ScanHistoryEntry>.from(await loadHistory());
    current.insert(0, entry);
    await _saveHistory(current);
    return current;
  }

  Future<List<ScanHistoryEntry>> removeEntry(String id) async {
    final current = (await loadHistory()).where((e) => e.id != id).toList();
    await _saveHistory(current);
    return current;
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
