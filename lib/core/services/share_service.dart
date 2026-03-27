// lib/core/services/share_service.dart
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ShareService {
  static final ShareService _instance = ShareService._internal();
  factory ShareService() => _instance;
  ShareService._internal();

  Future<void> shareApp(BuildContext context) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final appName = packageInfo.appName;
      final appVersion = packageInfo.version;

      final shareText = '''
Check out $appName!
$appName is a professional Hyperbaric Chamber Control System.
Version: $appVersion

Download it now from the app store!
      ''';

      await SharePlus.instance.share(
        ShareParams(
          text: shareText,
          subject: 'Check out $appName',
        ),
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to share app: $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}


/*
*  WHEN APP BECOME ON LIVE (GOOGLE AND APP STORE)
*
import 'dart:io'; // Required for Platform check

Future<void> shareApp(BuildContext context) async {
  try {
    final packageInfo = await PackageInfo.fromPlatform();
    final appName = packageInfo.appName;
    final appVersion = packageInfo.version;
    final packageName = packageInfo.packageName; // e.g., com.yourcompany.flutterstarterapp

    // 1. Define your Store IDs
    // For Android, it's usually your package name.
    // For iOS, you get this from App Store Connect (e.g., 123456789).
    const String iosAppId = 'YOUR_IOS_APP_ID_HERE';

    // 2. Build the link based on the Platform
    String appLink = '';
    if (Platform.isAndroid) {
      appLink = 'https://play.google.com/store/apps/details?id=$packageName';
    } else if (Platform.isIOS) {
      appLink = 'https://apps.apple.com/app/id$iosAppId';
    }

    final shareText = '''
Check out $appName!
$appName is a professional Hyperbaric Chamber Control System.
Version: $appVersion

Download it now:
$appLink
    ''';

    await Share.share(shareText, subject: 'Check out $appName');

  } catch (e) {
    // ... your error handling
  }
}
*
* */
