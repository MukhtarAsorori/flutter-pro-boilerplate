// lib/features/settings/presentation/pages/settings_page.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_settings_ui/flutter_settings_ui.dart';
import '../../../../app/theme/theme_mode_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/services/share_service.dart';
import '../riverpod/settings_providers.dart';
import '../widgets/animated_bottom_sheet.dart';
import '../widgets/custom_alert_dialog.dart';
import '../widgets/language_option_card.dart';
import '../widgets/theme_option_card.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  // final NotificationService _notificationService = NotificationService();
  // final RateAppService _rateAppService = RateAppService();
  final ShareService _shareService = ShareService();

  final bool _pushNotificationsEnabled = true;
  final bool _emailNotificationsEnabled = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppDurations.animationDuration,
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: AppDimensions.defaultAnimationCurve,
    );
    _animationController.forward();
    // _loadNotificationPreferences();
  }

  /*Future<void> _loadNotificationPreferences() async {
    _pushNotificationsEnabled =
    await _notificationService.isPushNotificationsEnabled();
    _emailNotificationsEnabled =
    await _notificationService.isEmailNotificationsEnabled();
    if (mounted) setState(() {});
  }*/

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeModeAsync = ref.watch(themeModeProvider);
    final langAsync = ref.watch(languageProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'settings.title'.tr(),
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: AppDimensions.fontSizeXXL.sp,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: langAsync.when(
          data: (currentLang) => themeModeAsync.when(
            data: (currentTheme) => SettingsList(
              lightTheme: SettingsThemeData(
                settingsListBackground: colorScheme.surface,
                settingsSectionBackground: colorScheme.surface,
                dividerColor: colorScheme.outlineVariant
                    .withValues(alpha: AppColors.dividerOpacity),
              ),
              darkTheme: SettingsThemeData(
                settingsListBackground: colorScheme.surface,
                settingsSectionBackground: colorScheme.surface,
                dividerColor: colorScheme.outlineVariant
                    .withValues(alpha: AppColors.dividerOpacity),
              ),
              sections: [
                _buildAppearanceSection(currentTheme, currentLang),
                // _buildNotificationsSection(),
                // _buildPrivacySecuritySection(),
                _buildSupportSection(),
                _buildAboutSection(),
              ],
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const Center(child: Icon(Icons.error, size: 48)),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => const Center(child: Icon(Icons.error, size: 48)),
        ),
      ),
    );
  }

  SettingsSection _buildAppearanceSection(ThemeMode themeMode, String languageCode) {
    final colorScheme = Theme.of(context).colorScheme;

    return SettingsSection(
      title: Padding(
        padding: EdgeInsets.only(
          left: AppDimensions.spacingL.w,
          bottom: AppDimensions.spacingM.h,
          top: AppDimensions.spacingM.h,
        ),
        child: Text(
          'settings.appearance'.tr(),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: AppDimensions.fontSizeS.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: colorScheme.primary,
          ),
        ),
      ),
      tiles: [
    SettingsTile.navigation(
    title: Text('settings.theme'.tr(), style: Theme.of(context).listTileTheme.titleTextStyle),
    description: Text(_getThemeDescription(themeMode), style: Theme.of(context).listTileTheme.subtitleTextStyle),
    leading: Icon(Icons.palette_outlined, color: colorScheme.primary),
    onPressed: (context) {
    _showThemeDialog(themeMode);
    },
    ),
        SettingsTile.navigation(
          title: Text('settings.language'.tr(), style: Theme.of(context).listTileTheme.titleTextStyle),
          description: Text(_getLanguageDescription(languageCode), style: Theme.of(context).listTileTheme.subtitleTextStyle),
          leading: Icon(
            Icons.language_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _showLanguageDialog(languageCode),
        ),
      ],
    );
  }

  /*SettingsSection _buildNotificationsSection() {
    final colorScheme = Theme.of(context).colorScheme;

    return SettingsSection(
      title: Padding(
        padding: EdgeInsets.only(
          left: AppDimensions.spacingL.w,
          bottom: AppDimensions.spacingM.h,
          top: AppDimensions.spacingM.h,
        ),
        child: Text(
          'settings.notifications'.tr(),
          style: TextStyle(
            fontSize: AppDimensions.fontSizeS.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: colorScheme.primary,
          ),
        ),
      ),
      tiles: [
        SettingsTile.switchTile(
          title: Text('settings.push_notifications'.tr()),
          description: Text('settings.push_notifications_desc'.tr()),
          leading: Icon(
            Icons.notifications_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          initialValue: _pushNotificationsEnabled,
          onToggle: (value) async {
            setState(() => _pushNotificationsEnabled = value);
            await _notificationService.enablePushNotifications(value);
            if (value && mounted) {
              await _notificationService.sendTestNotification();
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('settings.push_notifications_enabled'.tr()),
                  behavior: SnackBarBehavior.floating,
                  duration: AppDurations.snackBarDuration,
                ),
              );
            }
          },
        ),
        SettingsTile.switchTile(
          title: Text('settings.email_notifications'.tr()),
          description: Text('settings.email_notifications_desc'.tr()),
          leading: Icon(
            Icons.email_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          initialValue: _emailNotificationsEnabled,
          onToggle: (value) async {
            setState(() => _emailNotificationsEnabled = value);
            await _notificationService.enableEmailNotifications(value);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    value
                        ? 'settings.email_notifications_enabled'.tr()
                        : 'settings.email_notifications_disabled'.tr(),
                  ),
                  behavior: SnackBarBehavior.floating,
                  duration: AppDurations.snackBarDuration,
                ),
              );
            }
          },
        ),
      ],
    );
  }*/

  /*SettingsSection _buildPrivacySecuritySection() {
    final colorScheme = Theme.of(context).colorScheme;

    return SettingsSection(
      title: Padding(
        padding: EdgeInsets.only(
          left: AppDimensions.spacingL.w,
          bottom: AppDimensions.spacingM.h,
          top: AppDimensions.spacingM.h,
        ),
        child: Text(
          'settings.privacy_security'.tr(),
          style: TextStyle(
            fontSize: AppDimensions.fontSizeS.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: colorScheme.primary,
          ),
        ),
      ),
      tiles: [
        SettingsTile.navigation(
          title: Text('settings.privacy_policy'.tr()),
          leading: Icon(
            Icons.privacy_tip_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _openUrl('https://yourwebsite.com/privacy'),
        ),
        SettingsTile.navigation(
          title: Text('settings.terms_of_service'.tr()),
          leading: Icon(
            Icons.description_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _openUrl('https://yourwebsite.com/terms'),
        ),
        SettingsTile.navigation(
          title: Text('settings.clear_cache'.tr()),
          description: Text('settings.clear_cache_desc'.tr()),
          leading: Icon(
            Icons.cleaning_services_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _showClearCacheDialog(),
        ),
      ],
    );
  }*/

  SettingsSection _buildSupportSection() {
    final colorScheme = Theme.of(context).colorScheme;

    return SettingsSection(
      title: Padding(
        padding: EdgeInsets.only(
          left: AppDimensions.spacingL.w,
          bottom: AppDimensions.spacingM.h,
          top: AppDimensions.spacingM.h,
        ),
        child: Text(
          'settings.support'.tr(),
          style: Theme.of(context).listTileTheme.titleTextStyle?.copyWith(
            fontSize: AppDimensions.fontSizeS.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: colorScheme.primary,
          ),
        ),
      ),
      tiles: [
        /*SettingsTile.navigation(
          title: Text('settings.rate_app'.tr()),
          leading: Icon(
            Icons.star_outline,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _rateApp(),
        ),*/
        SettingsTile.navigation(
          title: Text('settings.share_app'.tr(), style: Theme.of(context).listTileTheme.subtitleTextStyle),
          leading: Icon(
            Icons.share_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _shareApp(),
        ),
        /*SettingsTile.navigation(
          title: Text('settings.feedback'.tr()),
          leading: Icon(
            Icons.feedback_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _sendFeedback(),
        ),*/
        /*SettingsTile.navigation(
          title: Text('settings.contact_us'.tr()),
          leading: Icon(
            Icons.contact_support_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _contactUs(),
        ),*/
      ],
    );
  }

  SettingsSection _buildAboutSection() {
    final colorScheme = Theme.of(context).colorScheme;

    return SettingsSection(
      title: Padding(
        padding: EdgeInsets.only(
          left: AppDimensions.spacingL.w,
          bottom: AppDimensions.spacingM.h,
          top: AppDimensions.spacingM.h,
        ),
        child: Text(
          'settings.about'.tr(),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: AppDimensions.fontSizeS.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: colorScheme.primary,
          ),
        ),
      ),
      tiles: [
        SettingsTile.navigation(
          title: Text('settings.version'.tr(), style: Theme.of(context).listTileTheme.titleTextStyle,),
          description: Text(AppConstants.appVersion, style: Theme.of(context).textTheme.titleMedium,),
          leading: Icon(
            Icons.info_outline,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _showVersionDialog(),
        ),
        SettingsTile.navigation(
          title: Text('settings.open_source_licenses'.tr(), style: Theme.of(context).listTileTheme.titleTextStyle),
          leading: Icon(
            Icons.code_outlined,
            color: colorScheme.primary,
            size: AppDimensions.iconSizeM.sp,
          ),
          onPressed: (context) => _showOpenSourceLicenses(),
        ),
      ],
    );
  }

  String _getThemeDescription(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.system:
        return 'settings.theme_system'.tr();
      case ThemeMode.light:
        return 'settings.theme_light'.tr();
      case ThemeMode.dark:
        return 'settings.theme_dark'.tr();
    }
  }

  String _getLanguageDescription(String languageCode) {
    switch (languageCode) {
      case AppConstants.englishCode:
        return AppConstants.englishName;
      case AppConstants.arabicCode:
        return AppConstants.arabicName;
      case AppConstants.turkishCode:
        return AppConstants.turkishName;
      default:
        return '';
    }
  }

  void _showThemeDialog(ThemeMode currentMode) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXL.r),
        ),
      ),
      builder: (context) => AnimatedBottomSheet(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spacingXL.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'settings.select_theme'.tr(),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppDimensions.spacingXL.h),
              ThemeOptionCard(
                mode: ThemeMode.system,
                currentMode: currentMode,
                onTap: () => _updateTheme(ThemeMode.system),
                icon: Icons.settings_suggest_outlined,
                label: 'settings.theme_system'.tr(),
              ),
              ThemeOptionCard(
                mode: ThemeMode.light,
                currentMode: currentMode,
                onTap: () => _updateTheme(ThemeMode.light),
                icon: Icons.light_mode_outlined,
                label: 'settings.theme_light'.tr(),
              ),
              ThemeOptionCard(
                mode: ThemeMode.dark,
                currentMode: currentMode,
                onTap: () => _updateTheme(ThemeMode.dark),
                icon: Icons.dark_mode_outlined,
                label: 'settings.theme_dark'.tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _updateTheme(ThemeMode mode) {
    ref.read(themeModeProvider.notifier).setThemeMode(mode);
    if (mounted) Navigator.pop(context);
  }

  void _showLanguageDialog(String currentLang) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXL.r),
        ),
      ),
      builder: (context) => AnimatedBottomSheet(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spacingXL.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'settings.select_language'.tr(),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppDimensions.spacingXL.h),
              LanguageOptionCard(
                code: AppConstants.englishCode,
                currentLang: currentLang,
                onTap: () => _updateLanguage(AppConstants.englishCode),
                flag: AppConstants.englishFlag,
                label: AppConstants.englishName,
              ),
              LanguageOptionCard(
                code: AppConstants.arabicCode,
                currentLang: currentLang,
                onTap: () => _updateLanguage(AppConstants.arabicCode),
                flag: AppConstants.arabicFlag,
                label: AppConstants.arabicName,
              ),
              LanguageOptionCard(
                code: AppConstants.turkishCode,
                currentLang: currentLang,
                onTap: () => _updateLanguage(AppConstants.turkishCode),
                flag: AppConstants.turkishFlag,
                label: AppConstants.turkishName,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _updateLanguage(String code) async {
    final notifier = ref.read(languageProvider.notifier);
    await notifier.changeLanguage(code);

    if (mounted) {
      await context.setLocale(Locale(code));
    }

    if (mounted) Navigator.pop(context);
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => CustomAlertDialog(
        title: 'settings.clear_cache'.tr(),
        content: Text('settings.clear_cache_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('common.cancel').tr(),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              final messenger = ScaffoldMessenger.of(context);
              await _clearCache();
              if (!mounted) return;
              messenger.showSnackBar(
                SnackBar(
                  content: Text('settings.cache_cleared'.tr()),
                  behavior: SnackBarBehavior.floating,
                  duration: AppDurations.snackBarDuration,
                ),
              );
            },
            child: const Text('common.clear').tr(),
          ),
        ],
      ),
    );
  }

  Future<void> _clearCache() async {
    // Implement your cache clearing logic here
    // For example: clear image cache, database, etc.
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate work
  }

  void _showVersionDialog() {
    final colorScheme = Theme.of(context).colorScheme;

    showDialog(
      context: context,
      builder: (context) => CustomAlertDialog(
        title: 'settings.version'.tr(),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.info_outline,
              size: AppDimensions.iconSizeXL.sp,
              color: colorScheme.primary,
            ),
            SizedBox(height: AppDimensions.spacingL.h),
            Text(
              'Version ${AppConstants.appVersion}',
              style: TextStyle(
                fontSize: AppDimensions.fontSizeL.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: AppDimensions.spacingS.h),
            Text(
              'settings.version_details'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppDimensions.fontSizeS.sp,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('common.close').tr(),
          ),
        ],
      ),
    );
  }

  void _showOpenSourceLicenses() {
    // Implement open source licenses dialog or page
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusXL.r),
        ),
        title: Text('settings.open_source_licenses'.tr()),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              _buildLicenseTile('Flutter', 'BSD 3-Clause'),
              _buildLicenseTile('Riverpod', 'MIT'),
              _buildLicenseTile('Easy Localization', 'MIT'),
              _buildLicenseTile('Settings UI', 'MIT'),
              _buildLicenseTile('Google Fonts', 'Apache 2.0'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('common.close').tr(),
          ),
        ],
      ),
    );
  }

  Widget _buildLicenseTile(String name, String license) {
    return ListTile(
      title: Text(name),
      subtitle: Text(license),
      dense: true,
      titleTextStyle: Theme.of(context).textTheme.titleMedium,
      subtitleTextStyle: Theme.of(context).textTheme.bodySmall,
    );
  }

  Future<void> _shareApp() async {
    await _shareService.shareApp(context);
  }

  /*Future<void> _rateApp() async {
    await _rateAppService.rateApp();
  }



  Future<void> _sendFeedback() async {
    final email = Uri(
      scheme: 'mailto',
      path: 'support@flutterstarterapp.com',
      query: 'subject=${Uri.encodeComponent('App Feedback - Version ${AppConstants.appVersion}')}&body=${Uri.encodeComponent(_getFeedbackTemplate())}',
    );
    if (await canLaunchUrl(email)) {
      await launchUrl(email);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('settings.cannot_send_email'.tr()),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }*/

  String _getFeedbackTemplate() {
    return '''
Please share your feedback about the Hyperbaric Chamber Control System:

What do you like about the app?
_________________________________

What could be improved?
_________________________________

Any bugs or issues you encountered?
_________________________________

Device Information:
- Device: ${_getDeviceInfo()}
- OS Version: ${_getOSVersion()}
- App Version: ${AppConstants.appVersion}
''';
  }

  String _getDeviceInfo() {
    // Implement device info retrieval
    return 'Device Model';
  }

  String _getOSVersion() {
    // Implement OS version retrieval
    return 'OS Version';
  }

  /*Future<void> _contactUs() async {
    final email = Uri(
      scheme: 'mailto',
      path: 'support@flutterstarterapp.com',
      query: 'subject=${Uri.encodeComponent('Support Request')}',
    );
    if (await canLaunchUrl(email)) {
      await launchUrl(email);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('settings.cannot_send_email'.tr()),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }*/

  /*Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('settings.cannot_open_url'.tr()),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }*/
}