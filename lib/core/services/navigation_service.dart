// lib/core/services/navigation_service.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/routes/app_routes.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  late GlobalKey<NavigatorState> navigatorKey;

  void initialize(GlobalKey<NavigatorState> key) {
    navigatorKey = key;
  }

  BuildContext get context => navigatorKey.currentContext!;

  // Navigation methods
  void goToHome() => context.go(AppRoutes.home);
  void goToConnection() => context.go(AppRoutes.connection);
  void goToSettings() => context.go(AppRoutes.settings);
  void goBack() => context.pop();

  void pushNamed(String route, {Object? extra}) {
    context.push(route, extra: extra);
  }

  void replaceNamed(String route, {Object? extra}) {
    context.replace(route, extra: extra);
  }

  // Route checking
  String get currentLocation {
    final routeState = GoRouter.of(context).routerDelegate.currentConfiguration;
    return routeState.uri.path;
  }

  bool isCurrentRoute(String route) => currentLocation == route;
  bool isCurrentRouteStartsWith(String route) => currentLocation.startsWith(route);
}