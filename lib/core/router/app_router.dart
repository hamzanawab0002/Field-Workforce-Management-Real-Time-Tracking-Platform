import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fieldpulse/features/auth/providers/auth_provider.dart';
import 'package:fieldpulse/shared/widgets/app_bottom_nav.dart';

import 'package:fieldpulse/features/auth/screens/login_screen.dart';
import 'package:fieldpulse/features/attendance/screens/attendance_screen.dart';
import 'package:fieldpulse/features/location/screens/map_screen.dart';
import 'package:fieldpulse/features/tasks/screens/tasks_screen.dart';
import 'package:fieldpulse/features/verification/screens/verification_screen.dart';
import 'package:fieldpulse/features/notifications/screens/alerts_screen.dart';
import 'package:fieldpulse/features/profile/screens/profile_screen.dart';

class AppShell extends StatelessWidget {
  final Widget child;
  final String location;
  const AppShell({super.key, required this.child, required this.location});

  @override
  Widget build(BuildContext context) {
    int currentIndex = 0;
    if (location.startsWith('/tasks')) currentIndex = 1;
    if (location.startsWith('/map')) currentIndex = 2;
    if (location.startsWith('/alerts')) currentIndex = 3;
    if (location.startsWith('/profile')) currentIndex = 4;

    return Scaffold(
      body: child,
      bottomNavigationBar: AppBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/attendance');
              break;
            case 1:
              context.go('/tasks');
              break;
            case 2:
              context.go('/map');
              break;
            case 3:
              context.go('/alerts');
              break;
            case 4:
              context.go('/profile');
              break;
          }
        },
      ),
    );
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isAuth = authState.isAuthenticated;
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isAuth && !isLoggingIn) return '/login';
      if (isAuth && isLoggingIn) return '/attendance';

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(
          location: state.uri.path,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/attendance',
            builder: (context, state) => const AttendanceScreen(),
          ),
          GoRoute(
            path: '/tasks',
            builder: (context, state) => const TasksScreen(),
            routes: [
              GoRoute(
                path: 'verify',
                builder: (context, state) => const VerificationScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/map',
            builder: (context, state) => const MapScreen(),
          ),
          GoRoute(
            path: '/alerts',
            builder: (context, state) => const AlertsScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
});
