// lib/core/common/widgets/app_logo.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_dimensions.dart';

enum LogoSize {
  small,
  medium,
  large,
  xLarge,
  xxLarge,
  xxxLarge,
  xxxxLarge,
}

extension LogoSizeExtension on LogoSize {
  double get size {
    switch (this) {
      case LogoSize.small:
        return AppDimensions.logoSizeSmall;
      case LogoSize.medium:
        return AppDimensions.logoSizeMedium;
      case LogoSize.large:
        return AppDimensions.logoSizeLarge;
      case LogoSize.xLarge:
        return AppDimensions.logoSizeXLarge;
      case LogoSize.xxLarge:
        return AppDimensions.logoSizeXXLarge;
      case LogoSize.xxxLarge:
        return AppDimensions.logoSizeXXXLarge;
      case LogoSize.xxxxLarge:
        return AppDimensions.logoSizeXXXXLarge;
    }
  }

  double get iconSize {
    switch (this) {
      case LogoSize.small:
        return AppDimensions.logoIconSizeSmall;
      case LogoSize.medium:
        return AppDimensions.logoIconSizeMedium;
      case LogoSize.large:
        return AppDimensions.logoIconSizeLarge;
      case LogoSize.xLarge:
        return AppDimensions.logoIconSizeXLarge;
      case LogoSize.xxLarge:
        return AppDimensions.logoIconSizeXXLarge;
      default:
        return AppDimensions.logoIconSizeLarge;
    }
  }
}

class AppLogo extends StatelessWidget {
  final LogoSize size;
  final bool showText;
  final bool isAnimated;
  final VoidCallback? onTap;
  final Color? customColor;

  const AppLogo({
    super.key,
    this.size = LogoSize.large,
    this.showText = true,
    this.isAnimated = false,
    this.onTap,
    this.customColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final logoColor = customColor ?? colorScheme.primary;
    final logoWidget = isAnimated ? _buildAnimatedLogo(logoColor) : _buildStaticLogo(logoColor);

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: logoWidget,
      );
    }

    return logoWidget;
  }

  Widget _buildStaticLogo(Color logoColor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size.size.w,
          height: size.size.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                logoColor,
                logoColor.withValues(alpha: 0.8),
              ],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: logoColor.withValues(alpha: 0.3),
                blurRadius: AppDimensions.logoShadowBlurRadiusMedium.r,
                spreadRadius: AppDimensions.logoShadowSpreadRadiusSmall.r,
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.medical_services,
              size: size.iconSize.w,
              color: Colors.white,
            ),
          ),
        ),
        if (showText) ...[
          SizedBox(height: AppDimensions.spacingM.h),
          _buildLogoText(logoColor),
        ],
      ],
    );
  }

  Widget _buildAnimatedLogo(Color logoColor) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1000),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (value * 0.2),
          child: Opacity(
            opacity: value,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: size.size.w,
                  height: size.size.w,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        logoColor,
                        logoColor.withValues(alpha: 0.8),
                      ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: logoColor.withValues(alpha: 0.3),
                        blurRadius: AppDimensions.logoShadowBlurRadiusMedium.r,
                        spreadRadius: AppDimensions.logoShadowSpreadRadiusSmall.r,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.medical_services,
                      size: size.iconSize.w,
                      color: Colors.white,
                    ),
                  ),
                ),
                if (showText) ...[
                  SizedBox(height: AppDimensions.spacingM.h),
                  _buildLogoText(logoColor),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLogoText(Color logoColor) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [
              logoColor,
              logoColor.withValues(alpha: 0.7),
            ],
          ).createShader(bounds),
          child: Text(
            'HYPERBARIC',
            style: TextStyle(
              fontSize: AppDimensions.fontSizeM.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: Colors.white,
            ),
          ),
        ),
        Text(
          'CHAMBER CONTROL',
          style: TextStyle(
            fontSize: AppDimensions.fontSizeXS.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.8,
            color: logoColor.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}