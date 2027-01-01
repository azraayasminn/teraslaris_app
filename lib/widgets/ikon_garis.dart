import 'package:flutter/material.dart';

// Ikon garis yang tidak ada padanannya di Material Icons.
enum JenisIkon { susu, bintang }

class IkonGaris extends StatelessWidget {
  const IkonGaris(this.jenis, {super.key, required this.ukuran, required this.warna});

  final JenisIkon jenis;
  final double ukuran;
  final Color warna;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size.square(ukuran),
        painter: _PelukisIkon(jenis, warna),
      );
}

class _PelukisIkon extends CustomPainter {
  const _PelukisIkon(this.jenis, this.warna);

  final JenisIkon jenis;
  final Color warna;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24); // digambar pada kanvas 24x24
    final kuas = Paint()
      ..color = warna
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final p = Path();

    if (jenis == JenisIkon.susu) {
      // tutup, atap karton, badan, dan lipatan
      p
        ..moveTo(8, 2)
        ..lineTo(16, 2)
        ..lineTo(16, 5)
        ..lineTo(19, 10)
        ..lineTo(19, 20)
        ..quadraticBezierTo(19, 22, 17, 22)
        ..lineTo(7, 22)
        ..quadraticBezierTo(5, 22, 5, 20)
        ..lineTo(5, 10)
        ..lineTo(8, 5)
        ..close()
        ..moveTo(8, 5)
        ..lineTo(16, 5)
        ..moveTo(12, 5)
        ..lineTo(12, 10)
        ..moveTo(5, 10)
        ..lineTo(19, 10)
        ..moveTo(9, 15)
        ..lineTo(12, 15);
    } else {
      // bintang empat sudut
      p
        ..moveTo(12, 3)
        ..quadraticBezierTo(13.3, 10.7, 21, 12)
        ..quadraticBezierTo(13.3, 13.3, 12, 21)
        ..quadraticBezierTo(10.7, 13.3, 3, 12)
        ..quadraticBezierTo(10.7, 10.7, 12, 3)
        ..close();
    }
    canvas.drawPath(p, kuas);
  }

  @override
  bool shouldRepaint(_PelukisIkon lama) =>
      lama.jenis != jenis || lama.warna != warna;
}
