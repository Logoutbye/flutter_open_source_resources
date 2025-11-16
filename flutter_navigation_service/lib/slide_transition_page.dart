
import 'package:flutter/material.dart';

class SlideTransitionPage extends PageRouteBuilder {
  final Widget page;
  final bool applySlideTransition;
  final SlideDirection slideDirection;

  SlideTransitionPage({
    required this.page,
    this.applySlideTransition = true,
    this.slideDirection = SlideDirection.left,
  }) : super(
          pageBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
          ) {
            // Wrap page in RepaintBoundary for performance
            return RepaintBoundary(
              child: page,
            );
          },
          transitionsBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) {
            if (!applySlideTransition) return child;

            // Use a single Tween for performance
            final Offset beginOffset;
            switch (slideDirection) {
              case SlideDirection.left:
                beginOffset = const Offset(1.0, 0.0);
                break;
              case SlideDirection.right:
                beginOffset = const Offset(-1.0, 0.0);
                break;
              case SlideDirection.top:
                beginOffset = const Offset(0.0, 1.0);
                break;
              case SlideDirection.bottom:
                beginOffset = const Offset(0.0, -1.0);
                break;
            }

            final slideAnimation = Tween<Offset>(
              begin: beginOffset,
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
                reverseCurve: Curves.easeIn,
              ),
            );

            return SlideTransition(
              position: slideAnimation,
              child: child,
            );
          },
        );
}

enum SlideDirection { left, right, top, bottom }
