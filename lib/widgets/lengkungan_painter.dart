import 'package:flutter/material.dart';
import 'package:teraslaris_app/theme/app_colors.dart';

class LengkunganPainter extends CustomPainter {
  const LengkunganPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final dasar = size.height - 14;
    final garis = Paint()
      ..color = const Color(0x2EFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    void lengkung(double x, double puncak, double r) {
      final path = Path()
        ..moveTo(x - r, dasar)
        ..lineTo(x - r, puncak + r)
        ..arcToPoint(Offset(x + r, puncak + r), radius: Radius.circular(r))
        ..lineTo(x + r, dasar);
      canvas.drawPath(path, garis);
    }

    // Lengkungan tengah
    final atasTengah = size.height - w * 0.44;
    for (var i = 0; i < 3; i++) {
      lengkung(w * 0.5, atasTengah + i * w * 0.047, w * (0.193 - i * 0.047));
    }

    // Lengkungan kiri dan kanan
    final atasSamping = size.height - w * 0.36;
    for (final x in [w * 0.09, w * 0.91]) {
      for (var i = 0; i < 3; i++) {
        lengkung(x, atasSamping + i * w * 0.046, w * (0.17 - i * 0.046));
      }
    }

    final titik = Paint()..color = AppColors.kuning;
    canvas.drawCircle(Offset(w * 0.26, size.height - w * 0.348), 3, titik);
    canvas.drawCircle(Offset(w * 0.74, size.height - w * 0.348), 3, titik);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}