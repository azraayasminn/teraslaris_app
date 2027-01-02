import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// 1) lingkaran hijau mekar dari tombol panah
/// 2) bintang AI berputar
/// 3) layar usulan terbuka dari tengah
Route<T> transisiNaik<T>(Widget halaman) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 2200),
    reverseTransitionDuration: const Duration(milliseconds: 750),
    pageBuilder: (_, __, ___) => halaman,
    transitionsBuilder: (context, animasi, __, anak) {
      return AnimatedBuilder(
        animation: animasi,
        child: anak,
        builder: (context, isi) {
          // Saat kembali: layar menguncup lagi ke tombol panah
          if (animasi.status == AnimationStatus.reverse) {
            return ClipPath(
              clipper: _Lingkaran(
                Curves.easeInOutCubic.transform(animasi.value),
                dariPanah: true,
              ),
              child: isi,
            );
          }

          double tahap(double a, double b, [Curve c = Curves.easeInOutCubic]) =>
              Interval(a, b, curve: c).transform(animasi.value);

          final ukuran = MediaQuery.sizeOf(context);
          final muncul = tahap(0.25, 0.45, Curves.easeOutBack);
          final buka = tahap(0.70, 1.0);

          return Stack(
            children: [
              // 1. lingkaran hijau
              ClipPath(
                clipper: _Lingkaran(tahap(0.0, 0.35), dariPanah: true),
                child: const ColoredBox(
                  color: AppColors.hijau,
                  child: SizedBox.expand(),
                ),
              ),
              // 2. bintang dan teks
              Center(
                child: Transform.scale(
                  scale: muncul,
                  child: Material(
                    type: MaterialType.transparency,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.rotate(
                          angle: tahap(0.25, 0.75) * math.pi * 2,
                          child: const Icon(Icons.auto_awesome,
                              size: 64, color: AppColors.kuning),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: ukuran.width * 0.8,
                          child: const Text(
                            'Meracik paket untukmu…',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // 3. layar baru
              ClipPath(
                clipper: _Lingkaran(buka),
                child: isi,
              ),
            ],
          );
        },
      );
    },
  );
}

class _Lingkaran extends CustomClipper<Path> {
  _Lingkaran(this.progres, {this.dariPanah = false});
  final double progres;
  final bool dariPanah;

  @override
  Path getClip(Size size) {
    final pusat = dariPanah
        ? Offset(size.width - 48, size.height - 48)
        : size.center(Offset.zero);
    final maks =
        math.sqrt(size.width * size.width + size.height * size.height);
    return Path()
      ..addOval(Rect.fromCircle(center: pusat, radius: maks * progres));
  }

  @override
  bool shouldReclip(_Lingkaran lama) => lama.progres != progres;
}