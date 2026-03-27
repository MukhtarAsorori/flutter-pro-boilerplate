// lib/core/common/widgets/page_transitions.dart
import 'package:flutter/material.dart';

class PageTransitions {
  // ==================== TRANSITION BUILDER METHODS (Return Widget) ====================
  // These are used with GoRouter's CustomTransitionPage

  // Slide up transition - returns Widget
  static Widget slideUp(Widget child, Animation<double> animation) {
    const begin = Offset(0, 1);
    const end = Offset.zero;
    const curve = Curves.easeOutCubic;

    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
    var offsetAnimation = animation.drive(tween);

    return SlideTransition(
      position: offsetAnimation,
      child: child,
    );
  }

  // Fade transition - returns Widget
  static Widget fade(Widget child, Animation<double> animation) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  }

  // Scale transition - returns Widget
  static Widget scale(Widget child, Animation<double> animation) {
    const begin = 0.0;
    const end = 1.0;
    const curve = Curves.easeOutBack;

    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
    var scaleAnimation = animation.drive(tween);

    return ScaleTransition(
      scale: scaleAnimation,
      child: child,
    );
  }

  // Slide from right transition - returns Widget
  static Widget slideFromRight(Widget child, Animation<double> animation) {
    const begin = Offset(1, 0);
    const end = Offset.zero;
    const curve = Curves.easeOutCubic;

    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
    var offsetAnimation = animation.drive(tween);

    return SlideTransition(
      position: offsetAnimation,
      child: child,
    );
  }

  // Combined scale + fade transition - returns Widget
  static Widget scaleFade(Widget child, Animation<double> animation) {
    const curve = Curves.easeOutCubic;

    var scaleTween = Tween(begin: 0.8, end: 1.0).chain(CurveTween(curve: curve));
    var scaleAnimation = animation.drive(scaleTween);

    var fadeTween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));
    var fadeAnimation = animation.drive(fadeTween);

    return FadeTransition(
      opacity: fadeAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: child,
      ),
    );
  }

  // Zoom transition - returns Widget
  static Widget zoom(Widget child, Animation<double> animation) {
    const curve = Curves.easeOutCubic;

    var scaleTween = Tween(begin: 0.5, end: 1.0).chain(CurveTween(curve: curve));
    var scaleAnimation = animation.drive(scaleTween);

    return ScaleTransition(
      scale: scaleAnimation,
      child: child,
    );
  }

  // Slide from bottom with fade - returns Widget
  static Widget slideUpFade(Widget child, Animation<double> animation) {
    const begin = Offset(0, 0.3);
    const end = Offset.zero;
    const curve = Curves.easeOutCubic;

    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
    var offsetAnimation = animation.drive(tween);

    var fadeTween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));
    var fadeAnimation = animation.drive(fadeTween);

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: offsetAnimation,
        child: child,
      ),
    );
  }

  // Rotation transition - returns Widget
  static Widget rotate(Widget child, Animation<double> animation) {
    const curve = Curves.easeOutCubic;

    var rotationTween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));
    var rotationAnimation = animation.drive(rotationTween);

    return RotationTransition(
      turns: rotationAnimation,
      child: child,
    );
  }

  // ==================== ROUTE CREATION METHODS (Return Route) ====================
  // These are used with traditional Navigator

  static Route<dynamic> createFadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return fade(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  static Route<dynamic> createSlideUpRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return slideUp(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  static Route<dynamic> createScaleRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return scale(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  static Route<dynamic> createScaleFadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return scaleFade(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  static Route<dynamic> createSlideFromRightRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return slideFromRight(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  static Route<dynamic> createZoomRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return zoom(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  static Route<dynamic> createSlideUpFadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return slideUpFade(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  static Route<dynamic> createRotateRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return rotate(child, animation);
      },
      transitionDuration: const Duration(milliseconds: 500),
    );
  }
}