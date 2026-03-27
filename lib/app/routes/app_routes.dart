// lib/app/routes/app_routes.dart
class AppRoutes {
  // Prevent instantiation
  AppRoutes._();

  // Auth Routes
  static const String splash = '/';
  static const String login = '/login';
  static const String onboarding = '/onboarding';

  // Main App Routes
  static const String home = '/home';
  static const String connection = '/connection';
  static const String settings = '/settings';

  // Helper method to build nested routes
  static String buildRoute(String baseRoute, String subRoute) {
    return '$baseRoute/$subRoute';
  }

  // Check if route is a root route
  static bool isRootRoute(String route) {
    return route == home || route == connection || route == settings;
  }
}