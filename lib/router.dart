import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'providers/auth_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/organisations/organisations_screen.dart';
import 'screens/organisations/organisation_detail_screen.dart';
import 'screens/composts/composts_screen.dart';
import 'screens/composts/compost_detail_screen.dart';
import 'screens/stats/stats_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/journal/journal_screen.dart';
import 'screens/bacs/bac_detail_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      if (!isLoggedIn && !isAuthRoute) return '/login';
      if (isLoggedIn && isAuthRoute) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/organisations',
        builder: (context, state) => const OrganisationsScreen(),
      ),
      GoRoute(
        path: '/organisations/:id',
        builder: (context, state) => OrganisationDetailScreen(
          id: state.pathParameters['id']!,
        ),
      ),
      // TODO: Route sites
      // GoRoute(
      //   path: '/sites/:id',
      //   builder: (context, state) => SiteDetailScreen(id: state.pathParameters['id']!),
      // ),

      GoRoute(
        path: '/sites/:id/composts',
        builder: (context, state) => CompostsScreen(
          siteId: state.pathParameters['id']!,
        ),
      ),

      GoRoute(
        path: '/composts/:id',
        builder: (context, state) => CompostDetailScreen(
          id: state.pathParameters['id']!,
        ),
      ),

      GoRoute(
        path: '/stats',
        builder: (context, state) => const StatsScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),

      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),

      GoRoute(
        path: '/journal',
        builder: (context, state) => const JournalScreen(),
      ),
      GoRoute(
        path: '/bacs/:id',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return BacDetailScreen(
            bacId: state.pathParameters['id']!,
            compostId: extra?['compostId'] ?? '', // ← RÉCUPÈRE compostId
          );
        },
      ),
    ],
  );
});
