// lib/core/common/widgets/responsive_padding.dart
import 'package:flutter/material.dart';
import '../../utils/responsive_utils.dart';


class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsets mobilePadding;
  final EdgeInsets? tabletPadding;
  final EdgeInsets? desktopPadding;

  const ResponsivePadding({
    super.key,
    required this.child,
    required this.mobilePadding,
    this.tabletPadding,
    this.desktopPadding,
  });

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveUtils.getResponsivePadding(
      context,
      mobile: mobilePadding,
      tablet: tabletPadding ?? mobilePadding,
      desktop: desktopPadding ?? tabletPadding ?? mobilePadding,
    );

    return Padding(
      padding: padding,
      child: child,
    );
  }
}