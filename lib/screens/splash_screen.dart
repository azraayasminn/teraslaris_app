import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:teraslaris_app/screens/pilih_toko_screen.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import 'package:teraslaris_app/widgets/lengkungan_painter.dart';
import '../../widgets/logo_toko.dart';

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
      MaterialPageRoute(builder: (_) => const PilihTokoScreen()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.hijau,
        body: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: LengkunganPainter()),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LogoToko(ukuran: 90),
                  SizedBox(height: 22),
                  Text(
                    'TerasLaris',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tetangga kompak, dagangan laris',
                    style: TextStyle(color: Color(0xFFDCE8E2), fontSize: 15),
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