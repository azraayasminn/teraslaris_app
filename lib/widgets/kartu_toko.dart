import 'package:flutter/material.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import '../models/toko.dart';

class KartuToko extends StatelessWidget {
  final Toko toko;
  final bool dipilih;
  final VoidCallback onTap;

  const KartuToko({
    super.key,
    required this.toko,
    required this.dipilih,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Semantics(
        selected: dipilih,
        button: true,
        child: AnimatedScale(
         scale: dipilih ? 1.02 : 1,
         duration: const Duration(milliseconds: 260),
         curve: Curves.easeOutBack,
         child: Material(
          animationDuration: const Duration(milliseconds: 260),
          color: dipilih ? AppColors.hijauMuda : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: dipilih ? AppColors.hijau : AppColors.garis,
              width: dipilih ? 1.5 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      toko.foto,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          toko.nama,
                          style: const TextStyle(
                            fontSize: 14,
                            letterSpacing: 0,
                            fontWeight: FontWeight.w800,
                            color: AppColors.hijau,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          toko.deskripsi,
                          style: const TextStyle(
                            fontSize: 12,
                            letterSpacing: 0,
                            color: AppColors.abu,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    transitionBuilder: (anak, anim) =>
                        ScaleTransition(scale: anim, child: anak),
                    child: Icon(
                      dipilih
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      key: ValueKey(dipilih),
                      color: dipilih ? AppColors.hijau : AppColors.abu,
                    ),
                  ),
                ],
              ),
            ),
          ),
         ),
        ),
      ),
    );
  }
}