// lib/core/constants/app_dimensions.dart
import 'package:flutter/animation.dart';

class AppDimensions {
  // Animation Curves
  static const Curve defaultAnimationCurve = Curves.easeOutCubic;
  static const Curve bounceAnimationCurve = Curves.easeOutBack;
  static const Curve elasticAnimationCurve = Curves.elasticOut;
  static const Curve easeOutCurve = Curves.easeOut;
  static const Curve easeInOutCurve = Curves.easeInOut;

  // Splash Screen Durations
  static const double splashFadeOutDelay = 2500; // milliseconds
  static const double splashFadeOutDuration = 800; // milliseconds
  static const double splashAnimationDuration = 2000; // milliseconds
  static const double splashFadeInDuration = 800; // milliseconds
  static const double splashLoadingDelay = 1500; // milliseconds

  // Base Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 12.0;
  static const double spacingL = 16.0;
  static const double spacingXL = 20.0;
  static const double spacingXXL = 24.0;
  static const double spacingXXXL = 32.0;
  static const double spacingXXXXL = 40.0;
  static const double spacingXXXXXL = 48.0;
  static const double spacingXXXXXXL = 64.0;

  // Padding
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 12.0;
  static const double paddingL = 16.0;
  static const double paddingXL = 20.0;
  static const double paddingXXL = 24.0;
  static const double paddingXXXL = 32.0;

  // Margin
  static const double marginXS = 4.0;
  static const double marginS = 8.0;
  static const double marginM = 12.0;
  static const double marginL = 16.0;
  static const double marginXL = 20.0;
  static const double marginXXL = 24.0;
  static const double marginXXXL = 32.0;

  // Border Radius
  static const double radiusXS = 4.0;
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusXXL = 24.0;
  static const double radiusXXXL = 32.0;
  static const double radiusCircular = 999.0;

  // Font Sizes
  static const double fontSizeXXS = 10.0;
  static const double fontSizeXS = 12.0;
  static const double fontSizeS = 14.0;
  static const double fontSizeM = 16.0;
  static const double fontSizeL = 18.0;
  static const double fontSizeXL = 20.0;
  static const double fontSizeXXL = 24.0;
  static const double fontSizeXXXL = 28.0;
  static const double fontSizeXXXXL = 32.0;
  static const double fontSizeXXXXXL = 36.0;
  static const double fontSizeXXXXXXXXL = 40.0;

  // Icon Sizes
  static const double iconSizeXS = 16.0;
  static const double iconSizeS = 20.0;
  static const double iconSizeM = 24.0;
  static const double iconSizeL = 32.0;
  static const double iconSizeXL = 48.0;
  static const double iconSizeXXL = 64.0;
  static const double iconSizeXXXL = 80.0;
  static const double iconSizeXXXXL = 96.0;

  // Splash Screen Specific
  static const double splashLogoSize = 140.0;
  static const double splashLogoIconSize = 70.0;
  static const double splashTitleFontSize = 32.0;
  static const double splashSubtitleFontSize = 14.0;
  static const double splashLoadingTextFontSize = 10.0;
  static const double splashVersionFontSize = 12.0;
  static const double splashLoadingIndicatorSize = 40.0;
  static const double splashLoadingIndicatorStrokeWidth = 3.0;
  static const double splashShadowBlurRadius = 30.0;
  static const double splashShadowSpreadRadius = 5.0;
  static const double splashLogoShadowBlurRadius = 20.0;
  static const double splashLogoShadowSpreadRadius = 5.0;

  // Button Sizes
  static const double buttonHeightXS = 32.0;
  static const double buttonHeightS = 36.0;
  static const double buttonHeightM = 44.0;
  static const double buttonHeightL = 52.0;
  static const double buttonHeightXL = 60.0;

  // Input Field Sizes
  static const double inputFieldHeightXS = 40.0;
  static const double inputFieldHeightS = 44.0;
  static const double inputFieldHeightM = 48.0;
  static const double inputFieldHeightL = 56.0;

  // App Bar Sizes
  static const double appBarHeight = 56.0;
  static const double appBarExpandedHeight = 200.0;
  static const double appBarLeadingWidth = 56.0;

  // Bottom Navigation Bar
  static const double bottomNavBarHeight = 60.0;
  static const double bottomNavBarHeightTablet = 70.0;
  static const double bottomNavBarHeightDesktop = 80.0;
  static const double bottomNavBarCurveSize = 80.0;
  static const double bottomNavBarCurveSizeTablet = 100.0;
  static const double bottomNavBarCurveSizeDesktop = 120.0;
  static const double bottomNavBarTopOffset = -20.0;
  static const double bottomNavBarTopOffsetTablet = -25.0;
  static const double bottomNavBarTopOffsetDesktop = -30.0;

  // Card Dimensions
  static const double cardElevation = 2.0;
  static const double cardElevationHover = 8.0;

  // Dialog Dimensions
  static const double dialogMinWidth = 280.0;
  static const double dialogMaxWidth = 560.0;

  // Grid Dimensions
  static const int gridCrossAxisCountMobile = 2;
  static const int gridCrossAxisCountTablet = 3;
  static const int gridCrossAxisCountDesktop = 4;
  static const double gridChildAspectRatioMobile = 1.0;
  static const double gridChildAspectRatioTablet = 1.1;
  static const double gridChildAspectRatioDesktop = 1.2;

  // Breakpoints
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 1024.0;
  static const double desktopBreakpoint = 1440.0;

  // Logo Dimensions
  static const double logoSizeSmall = 40.0;
  static const double logoSizeMedium = 60.0;
  static const double logoSizeLarge = 80.0;
  static const double logoSizeXLarge = 100.0;
  static const double logoSizeXXLarge = 120.0;
  static const double logoSizeXXXLarge = 140.0;
  static const double logoSizeXXXXLarge = 160.0;

  // Logo Icon Sizes
  static const double logoIconSizeSmall = 24.0;
  static const double logoIconSizeMedium = 36.0;
  static const double logoIconSizeLarge = 48.0;
  static const double logoIconSizeXLarge = 60.0;
  static const double logoIconSizeXXLarge = 70.0;

  // Logo Border Radius
  static const double logoBorderRadiusSmall = 12.0;
  static const double logoBorderRadiusMedium = 16.0;
  static const double logoBorderRadiusLarge = 20.0;
  static const double logoBorderRadiusXLarge = 24.0;
  static const double logoBorderRadiusCircular = 999.0;

  // Logo Stroke Width
  static const double logoStrokeWidthThin = 1.5;
  static const double logoStrokeWidthRegular = 2.0;
  static const double logoStrokeWidthThick = 2.5;

  // Logo Shadow
  static const double logoShadowBlurRadiusSmall = 8.0;
  static const double logoShadowBlurRadiusMedium = 15.0;
  static const double logoShadowBlurRadiusLarge = 20.0;
  static const double logoShadowSpreadRadiusSmall = 2.0;
  static const double logoShadowSpreadRadiusMedium = 3.0;
  static const double logoShadowSpreadRadiusLarge = 5.0;
}