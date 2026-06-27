import 'package:hive_flutter/hive_flutter.dart';
import '../models/journal_entry.dart';

class StorageService {
  static const _boxName = 'journal';

  static Future<void> init() async {
    await Hive.initFlutter();
  }

  static Future<Box> _box() async {
    return await Hive.openBox(_boxName);
  }

  static Future<List<JournalEntry>> getAll() async {
    final box = await _box();
    final entries = <JournalEntry>[];
    for (final value in box.values) {
      if (value is Map) {
        entries.add(JournalEntry.fromJson(Map<String, dynamic>.from(value)));
      }
    }
    entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return entries;
  }

  static Future<void> save(JournalEntry entry) async {
    final box = await _box();
    await box.put(entry.id, entry.toJson());
  }

  static Future<void> delete(String id) async {
    final box = await _box();
    await box.delete(id);
  }
}
