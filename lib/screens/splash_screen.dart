import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:teraslaris_app/screens/pilih_toko_screen.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import 'package:teraslaris_app/widgets/lengkungan_painter.dart';
import '../../widgets/logo_toko.dart';
import '../../widgets/muncul.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2500), _bukaPilihToko);
  }

  void _bukaPilihToko() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => const PilihTokoScreen(),
        transitionsBuilder: (_, animasi, __, child) =>
            FadeTransition(opacity: animasi, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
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
            Positioned.fill(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 1, end: 0),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutCubic,
                child: const CustomPaint(painter: LengkunganPainter()),
                builder: (_, nilai, anak) => Transform.translate(
                  offset: Offset(0, 120 * nilai),
                  child: anak,
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOutBack,
                    child: const LogoToko(ukuran: 90),
                    builder: (_, nilai, anak) =>
                        Transform.scale(scale: nilai, child: anak),
                  ),
                  const SizedBox(height: 22),
                  const Muncul(
                    urutan: 3,
                    child: Text(
                      'TerasLaris',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Muncul(
                    urutan: 5,
                    child: Text(
                      'Tetangga kompak, dagangan laris',
                      style:
                          TextStyle(color: Color(0xFFDCE8E2), fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}