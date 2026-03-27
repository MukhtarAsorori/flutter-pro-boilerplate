// lib/features/settings/presentation/widgets/language_option_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';
import 'option_card.dart';

class LanguageOptionCard extends StatelessWidget {
  final String code;
  final String currentLang;
  final VoidCallback onTap;
  final String flag;
  final String label;

  const LanguageOptionCard({
    super.key,
    required this.code,
    required this.currentLang,
    required this.onTap,
    required this.flag,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return OptionCard(
      isSelected: code == currentLang,
      onTap: onTap,
      leading: Text(
        flag,
        style: TextStyle(fontSize: AppDimensions.fontSizeXXL.sp),
      ),
      title: label,
    );
  }
}