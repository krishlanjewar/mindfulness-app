import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/journal_entry.dart';

part 'journal_repository.g.dart';

class JournalRepository {
  static const String boxName = 'journal_entries';

  Future<void> saveEntry(JournalEntry entry) async {
    final box = Hive.box<JournalEntry>(boxName);
    await box.put(entry.id, entry);
  }

  List<JournalEntry> getEntries() {
    final box = Hive.box<JournalEntry>(boxName);
    return box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  }
}

@riverpod
JournalRepository journalRepository(JournalRepositoryRef ref) {
  return JournalRepository();
}
