// lib/features/settings/presentation/widgets/settings_section_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';

class SettingsSectionWidget extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SettingsSectionWidget({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        left: AppDimensions.spacingL.w,
        bottom: AppDimensions.spacingM.h,
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: AppDimensions.fontSizeS.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          color: colorScheme.primary,
        ),
      ),
    );
  }
}