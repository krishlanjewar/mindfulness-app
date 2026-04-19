import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/ambience_provider.dart';
import '../../../shared/widgets/ambience_card.dart';
import '../../../shared/widgets/tag_chip.dart';
import '../../../shared/widgets/empty_state.dart';

class AmbienceHomeScreen extends ConsumerWidget {
  const AmbienceHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredAmbiencesAsync = ref.watch(filteredAmbiencesProvider);
    final query = ref.watch(ambienceSearchQueryProvider);
    final selectedTags = ref.watch(ambienceTagFilterProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'ArvyaX',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
              ),
              titlePadding: const EdgeInsets.only(left: 20, bottom: 60),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.history),
                onPressed: () => context.push('/history'),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    onChanged: (value) =>
                        ref.read(ambienceSearchQueryProvider.notifier).setQuery(value),
                    decoration: InputDecoration(
                      hintText: 'Search ambiences...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['Focus', 'Calm', 'Sleep', 'Reset'].map((tag) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: TagChip(
                            label: tag,
                            isSelected: selectedTags.contains(tag),
                            onTap: () =>
                                ref.read(ambienceTagFilterProvider.notifier).toggleTag(tag),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          filteredAmbiencesAsync.when(
            data: (ambiences) {
              if (ambiences.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(
                    message: query.isEmpty && selectedTags.isEmpty
                        ? 'No ambiences found.'
                        : 'No results for your filters.',
                    buttonText: query.isNotEmpty || selectedTags.isNotEmpty
                        ? 'Clear Filters'
                        : null,
                    onButtonPressed: () {
                      ref.read(ambienceSearchQueryProvider.notifier).setQuery('');
                      ref.read(ambienceTagFilterProvider.notifier).clear();
                    },
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.8,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final ambience = ambiences[index];
                      return AmbienceCard(
                        ambience: ambience,
                        onTap: () => context.push('/detail/${ambience.id}'),
                      );
                    },
                    childCount: ambiences.length,
                  ),
                ),
              );
            },
            loading: () => const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (err, stack) => SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Failed to load ambiences'),
                    IconButton(
                      icon: const Icon(Icons.refresh),
                      onPressed: () => ref.invalidate(filteredAmbiencesProvider),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
        ],
      ),
    );
  }
}
