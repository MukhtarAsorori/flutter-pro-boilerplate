// lib/core/extensions/transition_extensions.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/page_transitions.dart';

extension TransitionExtensions on BuildContext {
  // Navigate with custom transitions
  void goToHomeWithTransition() {
    pushReplacementNamed('/home');
  }

  void goToConnectionWithTransition() {
    pushReplacementNamed('/connection');
  }

  void goToSettingsWithTransition() {
    pushReplacementNamed('/settings');
  }

  // Custom navigation with transitions - using route creation methods
  void pushWithTransition(Widget page, {TransitionType type = TransitionType.fade}) {
    Route<dynamic> route;
    switch (type) {
      case TransitionType.fade:
        route = PageTransitions.createFadeRoute(page);
        break;
      case TransitionType.slideUp:
        route = PageTransitions.createSlideUpRoute(page);
        break;
      case TransitionType.scale:
        route = PageTransitions.createScaleRoute(page);
        break;
      case TransitionType.scaleFade:
        route = PageTransitions.createScaleFadeRoute(page);
        break;
      case TransitionType.slideFromRight:
        route = PageTransitions.createSlideFromRightRoute(page);
        break;
      case TransitionType.zoom:
        route = PageTransitions.createZoomRoute(page);
        break;
      case TransitionType.slideUpFade:
        route = PageTransitions.createSlideUpFadeRoute(page);
        break;
      case TransitionType.rotate:
        route = PageTransitions.createRotateRoute(page);
        break;
    }
    Navigator.of(this).push(route);
  }

  // Push replacement with transition
  void pushReplacementWithTransition(Widget page, {TransitionType type = TransitionType.fade}) {
    Route<dynamic> route;
    switch (type) {
      case TransitionType.fade:
        route = PageTransitions.createFadeRoute(page);
        break;
      case TransitionType.slideUp:
        route = PageTransitions.createSlideUpRoute(page);
        break;
      case TransitionType.scale:
        route = PageTransitions.createScaleRoute(page);
        break;
      case TransitionType.scaleFade:
        route = PageTransitions.createScaleFadeRoute(page);
        break;
      case TransitionType.slideFromRight:
        route = PageTransitions.createSlideFromRightRoute(page);
        break;
      case TransitionType.zoom:
        route = PageTransitions.createZoomRoute(page);
        break;
      case TransitionType.slideUpFade:
        route = PageTransitions.createSlideUpFadeRoute(page);
        break;
      case TransitionType.rotate:
        route = PageTransitions.createRotateRoute(page);
        break;
    }
    Navigator.of(this).pushReplacement(route);
  }

  // Push and remove all until with transition
  void pushAndRemoveUntilWithTransition(Widget page, RoutePredicate predicate,
      {TransitionType type = TransitionType.fade}) {
    Route<dynamic> route;
    switch (type) {
      case TransitionType.fade:
        route = PageTransitions.createFadeRoute(page);
        break;
      case TransitionType.slideUp:
        route = PageTransitions.createSlideUpRoute(page);
        break;
      case TransitionType.scale:
        route = PageTransitions.createScaleRoute(page);
        break;
      case TransitionType.scaleFade:
        route = PageTransitions.createScaleFadeRoute(page);
        break;
      case TransitionType.slideFromRight:
        route = PageTransitions.createSlideFromRightRoute(page);
        break;
      case TransitionType.zoom:
        route = PageTransitions.createZoomRoute(page);
        break;
      case TransitionType.slideUpFade:
        route = PageTransitions.createSlideUpFadeRoute(page);
        break;
      case TransitionType.rotate:
        route = PageTransitions.createRotateRoute(page);
        break;
    }
    Navigator.of(this).pushAndRemoveUntil(route, predicate);
  }
}

enum TransitionType {
  fade,
  slideUp,
  scale,
  scaleFade,
  slideFromRight,
  zoom,
  slideUpFade,
  rotate,
}