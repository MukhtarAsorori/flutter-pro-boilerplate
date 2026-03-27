// lib/app/app.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterstarterapp/app/theme/theme_mode_provider.dart';
import '../core/common/widgets/bottom_nav_bar.dart';
import '../core/constants/app_constants.dart';
import '../core/constants/app_dimensions.dart';
import '../core/constants/app_durations.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/connection/presentation/pages/connection_page.dart';
import '../features/home/presentation/pages/splash_page.dart';
import '../features/settings/presentation/pages/settings_page.dart';
import '../app/theme/app_theme.dart';

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> with TickerProviderStateMixin {
  late PageController _pageController;
  int _currentIndex = AppConstants.homeIndex;
  // ignore: unused_field
  bool _isSplashFinished = false;
  bool _isMainContentReady = false;

  late AnimationController _splashFadeController;
  late AnimationController _mainScaleController;
  late Animation<double> _splashFadeAnimation;
  late Animation<double> _mainScaleAnimation;

  final Map<int, Widget> _pages = {
    AppConstants.homeIndex: const HomePage(),
    AppConstants.connectionIndex: const ConnectionPage(),
    AppConstants.settingsIndex: const SettingsPage(),
  };

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);

    // Splash fade out animation
    _splashFadeController = AnimationController(
      duration: AppDurations.splashFadeOutDuration,
      vsync: this,
    );
    _splashFadeAnimation = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(
        parent: _splashFadeController,
        curve: AppDimensions.easeOutCurve,
      ),
    );

    // Main content scale in animation
    _mainScaleController = AnimationController(
      duration: AppDurations.splashFadeOutDuration,
      vsync: this,
    );
    _mainScaleAnimation = Tween<double>(begin: 0.95, end: 1).animate(
      CurvedAnimation(
        parent: _mainScaleController,
        curve: AppDimensions.easeOutCurve,
      ),
    );

    // Ensure main content is built before fading out splash
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _isMainContentReady = true;
      });
    });

    // Start fade out after delay
    Future.delayed(AppDurations.splashFadeOutDelay, () {
      if (mounted && _isMainContentReady) {
        _splashFadeController.forward();
        _mainScaleController.forward().then((_) {
          if (mounted) {
            setState(() {
              _isSplashFinished = true;
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _splashFadeController.dispose();
    _mainScaleController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: AppDurations.animationDuration,
      curve: AppDimensions.defaultAnimationCurve,
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final themeModeValue = themeMode.value ?? ThemeMode.system;
    final backgroundColor = Theme.of(context).colorScheme.surface;

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: lightTheme(),
          darkTheme: darkTheme(),
          themeMode: themeModeValue,
          home: Container(
            color: backgroundColor,
            child: Stack(
              children: [
                // Main app content with scale animation
                AnimatedBuilder(
                  animation: _mainScaleAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _mainScaleAnimation.value,
                      child: Opacity(
                        opacity: _isMainContentReady ? 1.0 : 0.0,
                        child: Scaffold(
                          backgroundColor: backgroundColor,
                          body: PageView(
                            controller: _pageController,
                            onPageChanged: (index) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                            children: _pages.values.toList(),
                          ),
                          bottomNavigationBar: BottomNavBar(
                            currentIndex: _currentIndex,
                            onTap: _onTabTapped,
                          ),
                        ),
                      ),
                    );
                  },
                ),

                // Splash screen with fade out
                AnimatedBuilder(
                  animation: _splashFadeAnimation,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _splashFadeAnimation.value,
                      child: IgnorePointer(
                        ignoring: _splashFadeAnimation.value < 0.1,
                        child: const SplashPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}