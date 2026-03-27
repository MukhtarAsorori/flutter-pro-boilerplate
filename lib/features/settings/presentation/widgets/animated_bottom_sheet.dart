// lib/features/settings/presentation/widgets/animated_bottom_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';

class AnimatedBottomSheet extends StatelessWidget {
  final Widget child;
  final double? height;

  const AnimatedBottomSheet({
    super.key,
    required this.child,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusXL.r)),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: AppDimensions.spacingM.h),
            width: AppDimensions.spacingXL.w,
            height: AppDimensions.spacingXS.h,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(AppDimensions.radiusS.r),
            ),
          ),
          child,
        ],
      ),
    );
  }
}