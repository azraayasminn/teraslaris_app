import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

const _total = 2800; // milidetik

// Tombol -> bulatan loading -> melesat ke atas -> menyebar menjadi header.
Route<void> ruteTumpah({
  required Widget halaman,
  required Rect tombol,
  required GlobalKey kunciHeader,
}) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: _total),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (_, _, _) => halaman,
    transitionsBuilder: (context, animasi, _, anak) {
      return AnimatedBuilder(
        animation: animasi,
        builder: (_, _) {
          final kembali = animasi.status == AnimationStatus.reverse;
          final selesai = animasi.isCompleted;
          return Stack(
            fit: StackFit.expand,
            children: [
              IgnorePointer(
                ignoring: !selesai,
                child: Opacity(
                  opacity: kembali ? animasi.value : (selesai ? 1 : 0),
                  child: anak,
                ),
              ),
              if (!selesai && !kembali)
                IgnorePointer(
                  child: CustomPaint(
                    painter: _PelukisAir(
                        animasi.value * _total, tombol, kunciHeader),
                  ),
                ),
            ],
          );
        },
      );
    },
  );
}

class _PelukisAir extends CustomPainter {
  _PelukisAir(this.ms, this.tombol, this.kunciHeader);

  final double ms;
  final Rect tombol;
  final GlobalKey kunciHeader;

  // kemajuan 0..1 di antara dua waktu
  double _fase(num awal, num akhir, [Curve kurva = Curves.linear]) =>
      kurva.transform(((ms - awal) / (akhir - awal)).clamp(0.0, 1.0));

  static double _antara(double a, double b, double t) => a + (b - a) * t;

  @override
  void paint(Canvas canvas, Size size) {
    final hijau = Paint()..color = AppColors.hijau;
    final tinggi = (kunciHeader.currentContext?.findRenderObject()
                as RenderBox?)
            ?.size
            .height ??
        295;
    final tengah = tombol.center;
    final d = tombol.height; // diameter bulatan

    // isi layar lama memudar jadi putih
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Colors.white.withValues(alpha: _fase(1300, 1700)),
    );

    if (ms < 1700) {
      _tombolLoading(canvas, hijau);
    } else if (ms < 1850) {
      // gepeng sebentar, ancang-ancang
      final p = math.sin(math.pi * _fase(1700, 1850));
      canvas.drawOval(
        Rect.fromCenter(
            center: tengah + Offset(0, 8 * p),
            width: d * (1 + 0.4 * p),
            height: d * (1 - 0.35 * p)),
        hijau,
      );
    } else if (ms < 2150) {
      _melesat(canvas, hijau, tengah, d, tinggi * 0.5);
    } else {
      _menyebar(canvas, size, hijau, tinggi);
    }
  }

  void _tombolLoading(Canvas canvas, Paint hijau) {
    // tutup tombol asli supaya tidak terlihat dobel
    canvas.drawRect(tombol.inflate(1), Paint()..color = Colors.white);

    final ciut = _fase(0, 350, Curves.easeInOutCubic);
    final kotak = Rect.fromCenter(
      center: tombol.center,
      width: _antara(tombol.width, tombol.height, ciut),
      height: tombol.height,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          kotak, Radius.circular(_antara(15, tombol.height / 2, ciut))),
      hijau,
    );

    final teks = 1 - _fase(0, 150);
    if (teks > 0) {
      final tp = TextPainter(
        text: TextSpan(
          text: 'Lanjut sebagai toko ini',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white.withValues(alpha: teks),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, tombol.center - Offset(tp.width / 2, tp.height / 2));
    }

    // lingkaran loading
    final putar = _fase(250, 400) * (1 - _fase(1300, 1500));
    if (putar > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: tombol.center, radius: 10),
        ms / 1000 * math.pi * 2.6,
        math.pi * 1.5,
        false,
        Paint()
          ..color = Colors.white.withValues(alpha: putar)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  // tetesan memanjang: kepala naik duluan, ekornya menyusul
  void _melesat(
      Canvas canvas, Paint hijau, Offset asal, double d, double tujuan) {
    final kepala = _antara(
        asal.dy, tujuan, _fase(1850, 2150, Curves.easeInOutCubic));
    final ekor =
        _antara(asal.dy, tujuan, _fase(1950, 2200, Curves.easeInCubic));
    final r = _antara(d * 0.36, 11, _fase(1850, 2150));
    final x = asal.dx;

    canvas.drawCircle(Offset(x, kepala), r, hijau);
    canvas.drawPath(
      Path()
        ..moveTo(x - r, kepala)
        ..quadraticBezierTo(x - r * 0.25, kepala + r * 2, x - 2, ekor)
        ..lineTo(x + 2, ekor)
        ..quadraticBezierTo(x + r * 0.25, kepala + r * 2, x + r, kepala)
        ..close(),
      hijau,
    );
  }

  void _menyebar(Canvas canvas, Size size, Paint hijau, double tinggi) {
    final sebar = _fase(2150, 2500, Curves.easeOutCubic);
    final tenang = _fase(2400, _total);
    final cx = tombol.center.dx;

    final kiri = _antara(cx - 12, 0, sebar);
    final kanan = _antara(cx + 12, size.width, sebar);
    final atas = _antara(tinggi * 0.5 - 12, 0, sebar);
    final bawah = _antara(tinggi * 0.5 + 12, tinggi, sebar);

    // bulat saat awal, sudut atas lalu mengotak, sudut bawah jadi 28
    final bulat = (1 - sebar) * math.min(kanan - kiri, bawah - atas) / 2;
    final sudutBawah = math.max(bulat, 28 * sebar);
    // tepi bawah bergoyang lalu diam
    final goyang = 18 * math.sin(math.pi * math.min(1, sebar)) +
        10 * (1 - tenang) * sebar;

    final p = Path()
      ..moveTo(kiri, atas + bulat)
      ..quadraticBezierTo(kiri, atas, kiri + bulat, atas)
      ..lineTo(kanan - bulat, atas)
      ..quadraticBezierTo(kanan, atas, kanan, atas + bulat)
      ..lineTo(kanan, bawah - sudutBawah)
      ..quadraticBezierTo(kanan, bawah, kanan - sudutBawah, bawah);

    final dari = kanan - sudutBawah;
    final ke = kiri + sudutBawah;
    for (var i = 1; i <= 50; i++) {
      final u = i / 50;
      p.lineTo(
        _antara(dari, ke, u),
        bawah +
            goyang *
                math.sin(math.pi * u) * // nol di kedua ujung
                math.sin(u * math.pi * 3 + ms / 70),
      );
    }
    p
      ..quadraticBezierTo(kiri, bawah, kiri, bawah - sudutBawah)
      ..close();
    canvas.drawPath(p, hijau);
  }

  @override
  bool shouldRepaint(_PelukisAir lama) => lama.ms != ms;
}