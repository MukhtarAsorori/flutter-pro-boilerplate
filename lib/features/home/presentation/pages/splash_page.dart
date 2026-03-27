// lib/features/home/presentation/pages/splash_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_durations.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: AppDurations.splashAnimationDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0, 0.6, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOutBack),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.4, 1, curve: Curves.easeOutCubic),
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.surface,
              colorScheme.surface,
              colorScheme.primaryContainer.withValues(alpha: 0.3),
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Animated background particles
              _buildParticleBackground(),

              // Main content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Animated logo container
                    AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _scaleAnimation.value,
                          child: Opacity(
                            opacity: _fadeAnimation.value,
                            child: Container(
                              width: AppDimensions.splashLogoSize.w,
                              height: AppDimensions.splashLogoSize.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.primary
                                        .withValues(alpha: 0.3),
                                    blurRadius: AppDimensions.splashShadowBlurRadius.r,
                                    spreadRadius: AppDimensions.splashShadowSpreadRadius.r,
                                  ),
                                ],
                              ),
                              child: _buildLogo(),
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: AppDimensions.spacingXXXXL.h),

                    // Animated title
                    SlideTransition(
                      position: _slideAnimation,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: Column(
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                colors: [
                                  colorScheme.primary,
                                  colorScheme.secondary,
                                ],
                              ).createShader(bounds),
                              child: Text(
                                'HYPERBARIC',
                                style: GoogleFonts.tajawal(
                                  fontSize: AppDimensions.splashTitleFontSize.sp,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Text(
                              'CHAMBER CONTROL',
                              style: GoogleFonts.tajawal(
                                fontSize: AppDimensions.splashSubtitleFontSize.sp,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1.5,
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: AppDimensions.spacingXXXXXXL.h),

                    // Loading indicator
                    _buildLoadingIndicator(),
                  ],
                ),
              ),

              // Version info
              Positioned(
                bottom: AppDimensions.spacingXXL.h,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    'Version 1.0.0',
                    style: GoogleFonts.tajawal(
                      fontSize: AppDimensions.splashVersionFontSize.sp,
                      color: colorScheme.onSurface
                          .withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: AppDimensions.splashLogoSize.w,
      height: AppDimensions.splashLogoSize.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary,
            colorScheme.secondary,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.4),
            blurRadius: AppDimensions.splashLogoShadowBlurRadius.r,
            spreadRadius: AppDimensions.splashLogoShadowSpreadRadius.r,
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.medical_services,
          size: AppDimensions.splashLogoIconSize,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildParticleBackground() {
    return TweenAnimationBuilder(
      duration: AppDurations.splashLoadingDelay,
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: CustomPaint(
            painter: ParticlePainter(value),
          ),
        );
      },
    );
  }

  Widget _buildLoadingIndicator() {
    final colorScheme = Theme.of(context).colorScheme;

    return TweenAnimationBuilder(
      duration: AppDurations.splashLoadingDelay,
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Column(
            children: [
              SizedBox(
                width: AppDimensions.splashLoadingIndicatorSize.w,
                height: AppDimensions.splashLoadingIndicatorSize.w,
                child: CircularProgressIndicator(
                  strokeWidth: AppDimensions.splashLoadingIndicatorStrokeWidth.w,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    colorScheme.primary,
                  ),
                ),
              ),
              SizedBox(height: AppDimensions.spacingL.h),
              Text(
                'INITIALIZING SYSTEM...',
                style: GoogleFonts.tajawal(
                  fontSize: AppDimensions.splashLoadingTextFontSize.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Custom particle painter for animated background
class ParticlePainter extends CustomPainter {
  final double progress;
  final List<Particle> particles;

  ParticlePainter(this.progress) : particles = _generateParticles();

  static List<Particle> _generateParticles() {
    return List.generate(50, (index) {
      return Particle(
        x: index * 7.2 % 100,
        y: (index * 13.7) % 100,
        size: 2 + (index % 5),
        opacity: 0.1 + (index % 10) / 10,
      );
    });
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      final paint = Paint()
        ..color = Colors.blue.withValues(alpha: particle.opacity * progress)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(
          (particle.x / 100) * size.width,
          (particle.y / 100) * size.height,
        ),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}

class Particle {
  final double x;
  final double y;
  final double size;
  final double opacity;

  const Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.opacity,
  });
}