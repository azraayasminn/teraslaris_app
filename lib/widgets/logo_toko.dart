import 'package:flutter/material.dart';
import 'package:teraslaris_app/theme/app_colors.dart';

class LogoToko extends StatelessWidget {
  final double ukuran;

  const LogoToko({super.key, required this.ukuran});

  @override
  Widget build(BuildContext context) {
    // FittedBox membuat ikon ikut mengecil halus saat animasi Hero
    return FittedBox(
      child: Container(
        width: ukuran,
        height: ukuran,
        decoration: BoxDecoration(
          color: AppColors.kuning,
          borderRadius: BorderRadius.circular(ukuran * 0.27),
        ),
        child: Icon(
          Icons.storefront_outlined,
          color: AppColors.hijau,
          size: ukuran * 0.56,
        ),
      ),
    );
  }
}