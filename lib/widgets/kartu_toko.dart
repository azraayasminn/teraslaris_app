import 'package:flutter/material.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import '../../../models/toko.dart';

class KartuToko extends StatefulWidget {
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
  State<KartuToko> createState() => _KartuTokoState();
}

class _KartuTokoState extends State<KartuToko> {
  bool _ditekan = false;

  @override
  Widget build(BuildContext context) {
    final dipilih = widget.dipilih;
    final sudut = BorderRadius.circular(16);
    const durasi = Duration(milliseconds: 220);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Semantics(
        selected: dipilih,
        button: true,
        child: AnimatedScale(
          scale: _ditekan ? 0.97 : 1,
          duration: const Duration(milliseconds: 120),
          child: AnimatedContainer(
            duration: durasi,
            decoration: BoxDecoration(
              color: dipilih ? AppColors.hijauMuda : Colors.white,
              borderRadius: sudut,
              border: Border.all(
                color: dipilih ? AppColors.hijau : AppColors.garis,
                width: 1.5,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: sudut,
                onTap: widget.onTap,
                onHighlightChanged: (v) => setState(() => _ditekan = v),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: widget.toko.warna,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(widget.toko.ikon,
                            color: Colors.white, size: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.toko.nama,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.hijau,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.toko.deskripsi,
                              style: const TextStyle(
                                  fontSize: 13, color: AppColors.abu),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      AnimatedSwitcher(
                        duration: durasi,
                        transitionBuilder: (child, animasi) =>
                            ScaleTransition(scale: animasi, child: child),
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
      ),
    );
  }
}