import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/journal_entry.dart';
import '../../../data/repositories/journal_repository.dart';

part 'journal_provider.g.dart';

@riverpod
class Journal extends _$Journal {
  @override
  List<JournalEntry> build() {
    return ref.watch(journalRepositoryProvider).getEntries();
  }

  Future<void> saveEntry({
    required String ambienceTitle,
    required String mood,
    required String text,
  }) async {
    final entry = JournalEntry(
      id: const Uuid().v4(),
      date: DateTime.now(),
      ambienceTitle: ambienceTitle,
      mood: mood,
      text: text,
    );
    await ref.read(journalRepositoryProvider).saveEntry(entry);
    state = ref.read(journalRepositoryProvider).getEntries();
  }
}
