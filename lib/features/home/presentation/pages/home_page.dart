// lib/features/home/presentation/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/common/widgets/responsive_grid.dart';
import '../../../../core/common/widgets/responsive_layout.dart';
import '../../../../core/common/widgets/responsive_padding.dart';
import '../../../../core/common/widgets/responsive_text.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/responsive_utils.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveLayout(
          mobileLayout: _buildMobileLayout(context, colorScheme),
          tabletLayout: _buildTabletLayout(context, colorScheme),
          desktopLayout: _buildDesktopLayout(context, colorScheme),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.spacingL.w),
      child: Column(
        children: [
          _buildHeader(context, colorScheme),
          SizedBox(height: AppDimensions.spacingL.h),
          _buildContent(context, colorScheme),
        ],
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context, ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.spacingXL.w),
      child: Column(
        children: [
          _buildHeader(context, colorScheme),
          SizedBox(height: AppDimensions.spacingXXL.h),
          _buildContent(context, colorScheme),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, ColorScheme colorScheme) {
    return Row(
      children: [
        // Sidebar for desktop
        Container(
          width: AppDimensions.spacingXXXXXL * 5.w, // 240.w
          color: colorScheme.surfaceContainerHighest,
          child: _buildSidebar(context, colorScheme),
        ),
        // Main content
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppDimensions.spacingXXL.w),
            child: Column(
              children: [
                _buildHeader(context, colorScheme),
                SizedBox(height: AppDimensions.spacingXXL.h),
                _buildContent(context, colorScheme),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, ColorScheme colorScheme) {
    return ResponsivePadding(
      mobilePadding: EdgeInsets.symmetric(vertical: AppDimensions.spacingM.h),
      tabletPadding: EdgeInsets.symmetric(vertical: AppDimensions.spacingL.h),
      desktopPadding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXL.h),
      child: Column(
        children: [
          Icon(
            Icons.medical_services,
            size: ResponsiveUtils.getResponsiveWidth(
              context,
              mobile: AppDimensions.iconSizeXXXL.w,
              tablet: AppDimensions.iconSizeXXXXL.w,
              desktop: AppDimensions.iconSizeXXXXL * 1.2.w,
            ),
            color: colorScheme.primary,
          ),
          SizedBox(height: AppDimensions.spacingL.h),
          ResponsiveText(
            'common.app_title'.tr(),
            mobileSize: AppDimensions.fontSizeXXL,
            tabletSize: AppDimensions.fontSizeXXXL,
            desktopSize: AppDimensions.fontSizeXXXXXL,
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppDimensions.spacingS.h),
          ResponsiveText(
            'common.welcome_message'.tr(),
            mobileSize: AppDimensions.fontSizeM,
            tabletSize: AppDimensions.fontSizeL,
            desktopSize: AppDimensions.fontSizeXL,
            color: colorScheme.onSurfaceVariant,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, ColorScheme colorScheme) {
    final items = List.generate(6, (index) => _buildCard(context, colorScheme, index));

    return ResponsiveGridView(
      crossAxisSpacing: AppDimensions.spacingM.w,
      mainAxisSpacing: AppDimensions.spacingM.h,
      children: items,
    );
  }

  Widget _buildCard(BuildContext context, ColorScheme colorScheme, int index) {
    return Card(
      elevation: AppDimensions.cardElevation,
      child: Container(
        padding: EdgeInsets.all(AppDimensions.spacingM.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite,
              size: ResponsiveUtils.getResponsiveWidth(
                context,
                mobile: AppDimensions.iconSizeL.w,
                tablet: AppDimensions.iconSizeXL.w,
                desktop: AppDimensions.iconSizeXXL.w,
              ),
              color: colorScheme.primary,
            ),
            SizedBox(height: AppDimensions.spacingS.h),
            ResponsiveText(
              'Item ${index + 1}',
              mobileSize: AppDimensions.fontSizeS,
              tabletSize: AppDimensions.fontSizeM,
              desktopSize: AppDimensions.fontSizeL,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, ColorScheme colorScheme) {
    return Column(
      children: [
        SizedBox(height: AppDimensions.spacingXXL.h),
        ListTile(
          leading: const Icon(Icons.dashboard),
          title: Text('common.dashboard'.tr()),
        ),
        ListTile(
          leading: const Icon(Icons.analytics),
          title: Text('common.analytics'.tr()),
        ),
        ListTile(
          leading: const Icon(Icons.history),
          title: Text('common.history'.tr()),
        ),
      ],
    );
  }
}