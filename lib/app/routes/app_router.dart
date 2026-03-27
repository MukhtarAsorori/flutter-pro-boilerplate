// lib/app/routes/app_router.dart
import 'dart:async'; // Required for FutureOr
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/common/widgets/main_shell.dart';
import '../../core/common/widgets/page_transitions.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/connection/presentation/pages/connection_page.dart';
import '../../features/home/presentation/pages/splash_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import 'app_routes.dart';


// Provider for GoRouter instance
final routerProvider = Provider<GoRouter>((ref) {
  return AppRouter.router;
});

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'shell');

  static GoRouter get router => GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: _buildRoutes(),
    errorBuilder: (context, state) => _buildErrorScreen(context, state),
    redirect: _redirect,
  );

  static List<RouteBase> _buildRoutes() {
    return [
      // Splash Route with custom transition
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SplashPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // Fade in splash screen
            return PageTransitions.fade(child, animation);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      ),

      // Login Route (if needed)
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Login Page')),
        ),
      ),

      // Shell Route for Main App with Bottom Navigation
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainShell(
            currentLocation: state.matchedLocation,
            child: child,
          );
        },
        routes: [
          // Home Route with scale+fade transition
          GoRoute(
            path: AppRoutes.home,
            name: 'home',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const HomePage(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return PageTransitions.scaleFade(child, animation);
              },
              transitionDuration: const Duration(milliseconds: 500),
            ),
          ),

          // Connection Route with slide up transition
          GoRoute(
            path: AppRoutes.connection,
            name: 'connection',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const ConnectionPage(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return PageTransitions.slideUp(child, animation);
              },
              transitionDuration: const Duration(milliseconds: 500),
            ),
          ),

          // Settings Route with slide from right transition
          GoRoute(
            path: AppRoutes.settings,
            name: 'settings',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const SettingsPage(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return PageTransitions.slideFromRight(child, animation);
              },
              transitionDuration: const Duration(milliseconds: 500),
            ),
          ),
        ],
      ),
    ];
  }

  static FutureOr<String?> _redirect(BuildContext context, GoRouterState state) {
    // Add authentication logic here
    const isAuthenticated = true; // Replace with actual auth check (e.g., from a provider)

    final isLoggingIn = state.matchedLocation == AppRoutes.login;
    final isAtSplash = state.matchedLocation == AppRoutes.splash;

    // If authenticated and trying to access login/splash, redirect to home
    if (isAuthenticated && (isLoggingIn || isAtSplash)) {
      return AppRoutes.home;
    }

    // Return null to proceed to the intended route
    return null;
  }

  static Widget _buildErrorScreen(BuildContext context, GoRouterState state) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64),
            const SizedBox(height: 16),
            Text('Page not found: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}