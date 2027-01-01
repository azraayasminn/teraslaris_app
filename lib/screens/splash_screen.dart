import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import '../widgets/lengkungan_painter.dart';
import '../widgets/logo_toko.dart';
import 'pilih_toko_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // Satu "jam" untuk semua animasi, dari 0.0 sampai 1.0
  late final AnimationController _jam = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3000),
  );

  // Logo terisi pada 8%-42% waktu
  late final Animation<double> _isi = CurvedAnimation(
    parent: _jam,
    curve: const Interval(0.08, 0.42, curve: Curves.easeInOut),
  );

  // Logo membal begitu selesai terisi
  late final Animation<double> _membal = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1, end: 1.12), weight: 40),
    TweenSequenceItem(
        tween: Tween(begin: 1.12, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 60),
  ]).animate(CurvedAnimation(parent: _jam, curve: const Interval(0.42, 0.60)));

  // Judul lalu tagline muncul bergantian
  late final Animation<double> _judul = CurvedAnimation(
    parent: _jam,
    curve: const Interval(0.46, 0.64, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _tagline = CurvedAnimation(
    parent: _jam,
    curve: const Interval(0.56, 0.74, curve: Curves.easeOutCubic),
  );

  // Ombak naik pada 74%-100% waktu
  late final Animation<double> _ombak = CurvedAnimation(
    parent: _jam,
    curve: const Interval(0.74, 1.0, curve: Curves.easeInOut),
  );

  @override
  void initState() {
    super.initState();
    _jam.forward().whenComplete(_bukaPilihToko);
  }

  void _bukaPilihToko() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 800),
        pageBuilder: (_, _, _) => const PilihTokoScreen(),
        transitionsBuilder: (_, animasi, _, halaman) =>
            FadeTransition(
          opacity: CurvedAnimation(parent: animasi, curve: Curves.easeInOutCubic),
          child: halaman,
        ),
      ),
    );
  }

  Widget _naikMuncul(Animation<double> anim, Widget isi) {
    return FadeTransition(
      opacity: anim,
      child: AnimatedBuilder(
        animation: anim,
        builder: (_, anak) => Transform.translate(
          offset: Offset(0, 16 * (1 - anim.value)),
          child: anak,
        ),
        child: isi,
      ),
    );
  }

  @override
  void dispose() {
    _jam.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.hijau,
        body: Stack(
          children: [
            // Lapisan 1: hiasan dan tulisan
            const Positioned.fill(
              child: CustomPaint(painter: LengkunganPainter()),
            ),
            Center(
              child: Transform.translate(
                offset: const Offset(0, -34),
                child: _naikMuncul(
                  _judul,
                  const Text(
                    'TerasLaris',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 44,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.5,
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: Transform.translate(
                offset: const Offset(0, 9),
                child: _naikMuncul(
                  _tagline,
                  const Text(
                    'Tetangga kompak, dagangan laris',
                    style: TextStyle(color: Color(0xFFDCE8E2), fontSize: 15),
                  ),
                ),
              ),
            ),
            // Lapisan 2: ombak putih
            Positioned.fill(
              child: CustomPaint(painter: _OmbakPainter(_ombak)),
            ),
            // Lapisan 3: logo, paling atas supaya tidak tertutup
            Center(
              child: Transform.translate(
                offset: const Offset(0, -124),
                child: ScaleTransition(
                 scale: _membal,
                 child: Hero(
                  tag: 'logo',
                  createRectTween: (a, b) =>
                      MaterialRectArcTween(begin: a, end: b),
                  child: SizedBox(
                    width: 90,
                    height: 90,
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        const Opacity(
                          opacity: 0.25,
                          child: LogoToko(ukuran: 90),
                        ),
                        AnimatedBuilder(
                          animation: _isi,
                          builder: (_, logo) => ClipRect(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              heightFactor: _isi.value,
                              child: logo,
                            ),
                          ),
                          child: const LogoToko(ukuran: 90),
                        ),
                      ],
                    ),
                  ),
                 ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OmbakPainter extends CustomPainter {
  _OmbakPainter(this.progres) : super(repaint: progres);

  final Animation<double> progres;

  @override
  void paint(Canvas canvas, Size size) {
    if (progres.value == 0) return;
    const tinggi = 40.0; // tinggi gelombang
    final w = size.width;
    // Permukaan air bergerak dari bawah layar ke atas layar
    final y = size.height + tinggi -
        (size.height + tinggi * 2) * progres.value;

    final air = Path()
      ..moveTo(0, y)
      ..quadraticBezierTo(w * 0.25, y - tinggi, w * 0.5, y)
      ..quadraticBezierTo(w * 0.75, y + tinggi, w, y)
      ..lineTo(w, size.height)
      ..lineTo(0, size.height)
      ..close();

    // ombak kuning tipis berjalan sedikit di depan ombak putih
    canvas.drawPath(
      air.shift(Offset(0, -28 * (1 - progres.value))),
      Paint()..color = AppColors.kuning.withValues(alpha: 0.6),
    );
    canvas.drawPath(air, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _OmbakPainter lama) => false;
}
