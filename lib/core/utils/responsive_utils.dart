// lib/core/utils/responsive_utils.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_dimensions.dart';

class ResponsiveUtils {
  // Device breakpoints using constants
  static double get mobileBreakpoint => AppDimensions.mobileBreakpoint;
  static double get tabletBreakpoint => AppDimensions.tabletBreakpoint;
  static double get desktopBreakpoint => AppDimensions.desktopBreakpoint;

  // Screen size categories
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= mobileBreakpoint &&
          MediaQuery.of(context).size.width < tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletBreakpoint;

  // Responsive value getters
  static double getResponsiveWidth(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context) && desktop != null) return desktop;
    if (isTablet(context) && tablet != null) return tablet;
    return mobile;
  }

  static double getResponsiveHeight(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context) && desktop != null) return desktop;
    if (isTablet(context) && tablet != null) return tablet;
    return mobile;
  }

  static double getResponsiveFontSize(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context) && desktop != null) return desktop;
    if (isTablet(context) && tablet != null) return tablet;
    return mobile;
  }

  // Responsive padding
  static EdgeInsets getResponsivePadding(BuildContext context, {
    required EdgeInsets mobile,
    EdgeInsets? tablet,
    EdgeInsets? desktop,
  }) {
    if (isDesktop(context) && desktop != null) return desktop;
    if (isTablet(context) && tablet != null) return tablet;
    return mobile;
  }

  // Grid configuration using constants
  static int getCrossAxisCount(BuildContext context) {
    if (isDesktop(context)) return AppDimensions.gridCrossAxisCountDesktop;
    if (isTablet(context)) return AppDimensions.gridCrossAxisCountTablet;
    return AppDimensions.gridCrossAxisCountMobile;
  }

  static double getChildAspectRatio(BuildContext context) {
    if (isDesktop(context)) return AppDimensions.gridChildAspectRatioDesktop;
    if (isTablet(context)) return AppDimensions.gridChildAspectRatioTablet;
    return AppDimensions.gridChildAspectRatioMobile;
  }

  // Bottom navigation bar dimensions using constants
  static double getBottomNavBarHeight(BuildContext context) {
    return getResponsiveHeight(
      context,
      mobile: AppDimensions.bottomNavBarHeight.h,
      tablet: AppDimensions.bottomNavBarHeightTablet.h,
      desktop: AppDimensions.bottomNavBarHeightDesktop.h,
    );
  }

  static double getBottomNavBarCurveSize(BuildContext context) {
    return getResponsiveWidth(
      context,
      mobile: AppDimensions.bottomNavBarCurveSize.w,
      tablet: AppDimensions.bottomNavBarCurveSizeTablet.w,
      desktop: AppDimensions.bottomNavBarCurveSizeDesktop.w,
    );
  }

  static double getBottomNavBarTopOffset(BuildContext context) {
    return getResponsiveHeight(
      context,
      mobile: AppDimensions.bottomNavBarTopOffset.h,
      tablet: AppDimensions.bottomNavBarTopOffsetTablet.h,
      desktop: AppDimensions.bottomNavBarTopOffsetDesktop.h,
    );
  }
}