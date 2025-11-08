import 'package:flutter/material.dart';

class SlideRightRoute extends PageRouteBuilder {
  final Widget page;

  SlideRightRoute({required this.page})
    : super(
        // Durasi animasi
        transitionDuration: const Duration(milliseconds: 300),

        // (pageBuilder) Fungsi untuk membangun halaman tujuan
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return page;
            },

        // (transitionsBuilder) Fungsi untuk membangun ANIMASI transisi
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              final fadeIn = Tween(begin: 0.0, end: 1.0);

              final scaleUp = Tween(begin: 0.9, end: 1.0);

              final curvedAnimation = CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOut,
              );

              return FadeTransition(
                opacity: fadeIn.animate(curvedAnimation),
                child: ScaleTransition(
                  scale: scaleUp.animate(curvedAnimation),
                  child: child,
                ),
              );
            },
      );
}
