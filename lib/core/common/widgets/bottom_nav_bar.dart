// lib/core/common/widgets/bottom_nav_bar.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutterstarterapp/core/constants/app_durations.dart';
import 'package:flutterstarterapp/core/constants/app_dimensions.dart';
import '../../utils/responsive_utils.dart';


class BottomNavBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppDurations.animationDuration,
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: AppDimensions.defaultAnimationCurve,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isTablet = ResponsiveUtils.isTablet(context);
    final isDesktop = ResponsiveUtils.isDesktop(context);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ConvexAppBar(
          height: ResponsiveUtils.getBottomNavBarHeight(context),
          backgroundColor: colorScheme.surface,
          activeColor: colorScheme.primary,
          color: colorScheme.onSurfaceVariant,
          curveSize: ResponsiveUtils.getBottomNavBarCurveSize(context),
          top: ResponsiveUtils.getBottomNavBarTopOffset(context),
          style: TabStyle.react,
          initialActiveIndex: widget.currentIndex,
          onTap: (index) {
            widget.onTap(index);
            _animationController.reset();
            _animationController.forward();
          },
          items: [
            TabItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home,
              title: isTablet || isDesktop ? 'common.home'.tr() : null,
            ),
            TabItem(
              icon: Icons.bluetooth_outlined,
              activeIcon: Icons.bluetooth,
              title: isTablet || isDesktop ? 'common.connection'.tr() : null,
            ),
            TabItem(
              icon: Icons.settings_outlined,
              activeIcon: Icons.settings,
              title: isTablet || isDesktop ? 'common.settings'.tr() : null,
            ),
          ],
        );
      },
    );
  }
}