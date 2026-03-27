// lib/features/settings/presentation/widgets/option_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';

class OptionCard extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final Widget leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const OptionCard({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM.r),
      child: Container(
        margin: EdgeInsets.only(bottom: AppDimensions.spacingM.h),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingL.w,
          vertical: AppDimensions.spacingM.h,
        ),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusM.r),
          border: Border.all(
            color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            leading,
            SizedBox(width: AppDimensions.spacingL.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: AppDimensions.fontSizeM.sp,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                    ),
                  ),
                  if (subtitle != null) ...[
                    SizedBox(height: AppDimensions.spacingXS.h),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: AppDimensions.fontSizeXS.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing!,
            if (isSelected && trailing == null)
              Icon(
                Icons.check_circle,
                color: colorScheme.primary,
                size: AppDimensions.iconSizeS.sp,
              ),
          ],
        ),
      ),
    );
  }
}