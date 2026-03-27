// lib/features/connection/presentation/pages/connection_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ConnectionPage extends StatelessWidget {
  const ConnectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.bluetooth,
                size: 80.sp,
                color: colorScheme.primary,
              ),
              SizedBox(height: 24.h),
              Text(
                'Connection Status',
                style: GoogleFonts.tajawal(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'No Device Connected',
                style: GoogleFonts.tajawal(
                  fontSize: 16.sp,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 24.h),
              ElevatedButton.icon(
                onPressed: () {
                  // Connection logic will be added here
                },
                icon: const Icon(Icons.bluetooth_searching),
                label: const Text('Search Devices'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 32.w,
                    vertical: 12.h,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}