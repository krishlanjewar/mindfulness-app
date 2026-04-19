import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../features/ambience/screens/ambience_home_screen.dart';
import '../features/ambience/screens/ambience_detail_screen.dart';
import '../features/player/screens/session_player_screen.dart';
import '../features/player/widgets/mini_player.dart';
import '../features/journal/screens/reflection_screen.dart';
import '../features/journal/screens/journal_history_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return Scaffold(
            body: Stack(
              children: [
                child,
                const Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: MiniPlayer(),
                ),
              ],
            ),
          );
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const AmbienceHomeScreen(),
          ),
          GoRoute(
            path: '/detail/:id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return AmbienceDetailScreen(ambienceId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/player',
        builder: (context, state) => const SessionPlayerScreen(),
      ),
      GoRoute(
        path: '/reflection',
        builder: (context, state) => const ReflectionScreen(),
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const JournalHistoryScreen(),
      ),
    ],
  );
}
