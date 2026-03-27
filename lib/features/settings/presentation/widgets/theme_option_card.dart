// lib/features/settings/presentation/widgets/theme_option_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';
import 'option_card.dart';

class ThemeOptionCard extends StatelessWidget {
  final ThemeMode mode;
  final ThemeMode currentMode;
  final VoidCallback onTap;
  final IconData icon;
  final String label;

  const ThemeOptionCard({
    super.key,
    required this.mode,
    required this.currentMode,
    required this.onTap,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return OptionCard(
      isSelected: mode == currentMode,
      onTap: onTap,
      leading: Icon(
        icon,
        color: mode == currentMode ? colorScheme.primary : colorScheme.onSurfaceVariant,
        size: AppDimensions.iconSizeM.sp,
      ),
      title: label,
    );
  }
}