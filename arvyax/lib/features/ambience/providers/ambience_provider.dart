import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../data/models/ambience.dart';
import '../../../data/repositories/ambience_repository.dart';

part 'ambience_provider.g.dart';

@riverpod
class AmbienceSearchQuery extends _$AmbienceSearchQuery {
  @override
  String build() => '';

  void setQuery(String query) => state = query;
}

@riverpod
class AmbienceTagFilter extends _$AmbienceTagFilter {
  @override
  Set<String> build() => {};

  void toggleTag(String tag) {
    if (state.contains(tag)) {
      state = {...state}..remove(tag);
    } else {
      state = {...state, tag};
    }
  }

  void clear() => state = {};
}

@riverpod
Future<List<Ambience>> filteredAmbiences(FilteredAmbiencesRef ref) async {
  final repository = ref.watch(ambienceRepositoryProvider);
  final query = ref.watch(ambienceSearchQueryProvider).toLowerCase();
  final selectedTags = ref.watch(ambienceTagFilterProvider);

  final allAmbiences = await repository.getAmbiences();

  return allAmbiences.where((ambience) {
    final matchesQuery = ambience.title.toLowerCase().contains(query);
    final matchesTags = selectedTags.isEmpty || selectedTags.contains(ambience.tag);
    return matchesQuery && matchesTags;
  }).toList();
}
