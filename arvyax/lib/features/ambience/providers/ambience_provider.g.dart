// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ambience_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$filteredAmbiencesHash() => r'f24444f0b059d5629ee76a48e4f237be571f16e6';

/// See also [filteredAmbiences].
@ProviderFor(filteredAmbiences)
final filteredAmbiencesProvider =
    AutoDisposeFutureProvider<List<Ambience>>.internal(
  filteredAmbiences,
  name: r'filteredAmbiencesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredAmbiencesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FilteredAmbiencesRef = AutoDisposeFutureProviderRef<List<Ambience>>;
String _$ambienceSearchQueryHash() =>
    r'cec9288c784a2401242de4dde0c34279eb9e6f3d';

/// See also [AmbienceSearchQuery].
@ProviderFor(AmbienceSearchQuery)
final ambienceSearchQueryProvider =
    AutoDisposeNotifierProvider<AmbienceSearchQuery, String>.internal(
  AmbienceSearchQuery.new,
  name: r'ambienceSearchQueryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ambienceSearchQueryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AmbienceSearchQuery = AutoDisposeNotifier<String>;
String _$ambienceTagFilterHash() => r'8af94a67ec5516d6853203e5bfe869697c519661';

/// See also [AmbienceTagFilter].
@ProviderFor(AmbienceTagFilter)
final ambienceTagFilterProvider =
    AutoDisposeNotifierProvider<AmbienceTagFilter, Set<String>>.internal(
  AmbienceTagFilter.new,
  name: r'ambienceTagFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ambienceTagFilterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AmbienceTagFilter = AutoDisposeNotifier<Set<String>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
