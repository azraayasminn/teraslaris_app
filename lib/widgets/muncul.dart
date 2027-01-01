import 'package:flutter/material.dart';

/// Animasi muncul: pudar sambil naik sedikit
class Muncul extends StatelessWidget {
  final Widget child;
  final int urutan;

  const Muncul({super.key, required this.child, this.urutan = 0});

  @override
  Widget build(BuildContext context) {
    final mulai = (urutan * 0.1).clamp(0.0, 0.6);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Interval(mulai, mulai + 0.4, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, nilai, anak) => Opacity(
        opacity: nilai,
        child: Transform.translate(
          offset: Offset(0, 20 * (1 - nilai)),
          child: anak,
        ),
      ),
    );
  }
}