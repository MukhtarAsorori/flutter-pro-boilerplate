// lib/core/common/widgets/app_logo_alt.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_dimensions.dart';

enum LogoStyle {
  classic,      // Medical cross style
  modern,       // Abstract chamber style
  minimal,      // Simple icon style
  gradient,     // Gradient circle style
  outlined,     // Outlined style
}

class AppLogoAlt extends StatelessWidget {
  final LogoStyle style;
  final double size;
  final bool showText;
  final VoidCallback? onTap;

  const AppLogoAlt({
    super.key,
    this.style = LogoStyle.classic,
    this.size = AppDimensions.logoSizeLarge,
    this.showText = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final logoWidget = _buildLogoByStyle(colorScheme);

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: logoWidget,
      );
    }

    return logoWidget;
  }

  Widget _buildLogoByStyle(ColorScheme colorScheme) {
    switch (style) {
      case LogoStyle.classic:
        return _buildClassicLogo(colorScheme);
      case LogoStyle.modern:
        return _buildModernLogo(colorScheme);
      case LogoStyle.minimal:
        return _buildMinimalLogo(colorScheme);
      case LogoStyle.gradient:
        return _buildGradientLogo(colorScheme);
      case LogoStyle.outlined:
        return _buildOutlinedLogo(colorScheme);
    }
  }

  Widget _buildClassicLogo(ColorScheme colorScheme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size.w,
          height: size.w,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(AppDimensions.logoBorderRadiusLarge.r),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.3),
                blurRadius: AppDimensions.logoShadowBlurRadiusMedium.r,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Medical cross
              Container(
                width: size.w * 0.6,
                height: size.w * 0.1,
                color: Colors.white,
              ),
              Container(
                width: size.w * 0.1,
                height: size.w * 0.6,
                color: Colors.white,
              ),
              // Center circle
              Container(
                width: size.w * 0.25,
                height: size.w * 0.25,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
        if (showText) ...[
          SizedBox(height: AppDimensions.spacingM.h),
          _buildLogoText(colorScheme),
        ],
      ],
    );
  }

  Widget _buildModernLogo(ColorScheme colorScheme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size.w,
          height: size.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colorScheme.primary,
                colorScheme.secondary,
              ],
            ),
            shape: BoxShape.circle,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Chamber symbol
              CustomPaint(
                size: Size(size.w * 0.7, size.w * 0.7),
                painter: ChamberPainter(colorScheme),
              ),
            ],
          ),
        ),
        if (showText) ...[
          SizedBox(height: AppDimensions.spacingM.h),
          _buildLogoText(colorScheme),
        ],
      ],
    );
  }

  Widget _buildMinimalLogo(ColorScheme colorScheme) {
    return Column(
       mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size.w,
          height: size.w,
          decoration: const BoxDecoration(
            color: Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.medical_services,
            size: size.w * 0.7,
            color: colorScheme.primary,
          ),
        ),
        if (showText) ...[
          SizedBox(height: AppDimensions.spacingS.h),
          _buildLogoText(colorScheme),
        ],
      ],
    );
  }

  Widget _buildGradientLogo(ColorScheme colorScheme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size.w,
          height: size.w,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 0.8,
              colors: [
                colorScheme.primary,
                colorScheme.primaryContainer,
              ],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.4),
                blurRadius: AppDimensions.logoShadowBlurRadiusLarge.r,
                spreadRadius: AppDimensions.logoShadowSpreadRadiusMedium.r,
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.medical_services,
              size: size.w * 0.5,
              color: Colors.white,
            ),
          ),
        ),
        if (showText) ...[
          SizedBox(height: AppDimensions.spacingM.h),
          _buildLogoText(colorScheme),
        ],
      ],
    );
  }

  Widget _buildOutlinedLogo(ColorScheme colorScheme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size.w,
          height: size.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: colorScheme.primary,
              width: AppDimensions.logoStrokeWidthThick.w,
            ),
          ),
          child: Center(
            child: Icon(
              Icons.medical_services,
              size: size.w * 0.5,
              color: colorScheme.primary,
            ),
          ),
        ),
        if (showText) ...[
          SizedBox(height: AppDimensions.spacingM.h),
          _buildLogoText(colorScheme),
        ],
      ],
    );
  }

  Widget _buildLogoText(ColorScheme colorScheme) {
    return Column(
      children: [
        Text(
          'HYPERBARIC',
          style: TextStyle(
            fontSize: AppDimensions.fontSizeM.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: colorScheme.primary,
          ),
        ),
        Text(
          'CHAMBER CONTROL',
          style: TextStyle(
            fontSize: AppDimensions.fontSizeXS.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.8,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

// Custom painter for chamber symbol
class ChamberPainter extends CustomPainter {
  final ColorScheme colorScheme;

  ChamberPainter(this.colorScheme);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5;

    // Draw outer circle
    canvas.drawCircle(center, radius, paint);

    // Draw inner circle
    canvas.drawCircle(center, radius * 0.6, paint);

    // Draw horizontal line
    canvas.drawLine(
      Offset(center.dx - radius * 0.8, center.dy),
      Offset(center.dx + radius * 0.8, center.dy),
      paint,
    );

    // Draw vertical line
    canvas.drawLine(
      Offset(center.dx, center.dy - radius * 0.8),
      Offset(center.dx, center.dy + radius * 0.8),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}