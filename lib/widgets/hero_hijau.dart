import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// Bidang hijau yang berubah dari tombol menjadi header beranda.
class HeroHijau extends StatelessWidget {
  const HeroHijau({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'bidang-hijau',
      createRectTween: (a, b) => RectTween(begin: a, end: b),
      flightShuttleBuilder: (_, animasi, _, _, _) => AnimatedBuilder(
        animation: animasi,
        builder: (_, _) {
          final t = animasi.value; // 0 = tombol, 1 = header
          return Material(
            color: AppColors.hijau,
            borderRadius: BorderRadius.lerp(
              BorderRadius.circular(15),
              const BorderRadius.vertical(bottom: Radius.circular(28)),
              t,
            ),
            child: Center(
              child: Opacity(
                opacity: math.max(0, 1 - t * 3), // tulisan tombol memudar
                child: const Text('Lanjut sebagai toko ini',
                    maxLines: 1,
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
              ),
            ),
          );
        },
      ),
      child: child,
    );
  }
}
