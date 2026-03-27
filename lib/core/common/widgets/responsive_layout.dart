// lib/core/widgets/responsive_layout.dart
import 'package:flutter/material.dart';

import '../../utils/responsive_utils.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileLayout;
  final Widget? tabletLayout;
  final Widget? desktopLayout;

  const ResponsiveLayout({
    super.key,
    required this.mobileLayout,
    this.tabletLayout,
    this.desktopLayout,
  });

  @override
  Widget build(BuildContext context) {
    if (ResponsiveUtils.isDesktop(context) && desktopLayout != null) {
      return desktopLayout!;
    }
    if (ResponsiveUtils.isTablet(context) && tabletLayout != null) {
      return tabletLayout!;
    }
    return mobileLayout;
  }
}