import 'package:flutter/material.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import '../../../models/toko.dart';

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
        child: Material(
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
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: toko.warna,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(toko.ikon, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          toko.nama,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.hijau,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          toko.deskripsi,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.abu,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    dipilih
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: dipilih ? AppColors.hijau : AppColors.abu,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}