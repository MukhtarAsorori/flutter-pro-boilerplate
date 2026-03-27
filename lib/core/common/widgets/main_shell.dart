// lib/core/common/widgets/main_shell.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes/app_routes.dart';
import '../../constants/app_constants.dart';
import 'bottom_nav_bar.dart';

class MainShell extends ConsumerStatefulWidget {
  final String currentLocation;
  final Widget child;

  const MainShell({
    super.key,
    required this.currentLocation,
    required this.child,
  });

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _getCurrentIndex(String location) {
    if (location.startsWith(AppRoutes.home)) return AppConstants.homeIndex;
    if (location.startsWith(AppRoutes.connection)) return AppConstants.connectionIndex;
    if (location.startsWith(AppRoutes.settings)) return AppConstants.settingsIndex;
    return AppConstants.homeIndex;
  }

  void _onTap(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
        break;
      case 1:
        context.go(AppRoutes.connection);
        break;
      case 2:
        context.go(AppRoutes.settings);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _getCurrentIndex(widget.currentLocation);

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) => _onTap(index, context),
      ),
    );
  }
}