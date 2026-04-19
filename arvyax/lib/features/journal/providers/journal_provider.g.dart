// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$journalHash() => r'ff9bede5bb0c2bb5ae0cc7a511decf6a55824217';

/// See also [Journal].
@ProviderFor(Journal)
final journalProvider =
    AutoDisposeNotifierProvider<Journal, List<JournalEntry>>.internal(
  Journal.new,
  name: r'journalProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$journalHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Journal = AutoDisposeNotifier<List<JournalEntry>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
