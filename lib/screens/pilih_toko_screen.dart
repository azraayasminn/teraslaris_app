import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import 'package:teraslaris_app/widgets/kartu_toko.dart';
import 'package:teraslaris_app/widgets/label_contoh.dart';
import '../../data/data_toko.dart';
import '../../widgets/logo_toko.dart';

class PilihTokoScreen extends StatefulWidget {
  const PilihTokoScreen({super.key});

  @override
  State<PilihTokoScreen> createState() => _PilihTokoScreenState();
}

class _PilihTokoScreenState extends State<PilihTokoScreen> {
  int _terpilih = 0;

  void _lanjut() {
    // TODO: ganti dengan navigasi ke halaman Beranda
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Masuk sebagai ${daftarToko[_terpilih].nama}')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  children: [
                    const Row(
                      children: [
                        LogoToko(ukuran: 30),
                        SizedBox(width: 10),
                        Text(
                          'TerasLaris',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.hijau,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 46),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: LabelContoh(),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Masuk sebagai toko mana?',
                      style: TextStyle(
                        fontSize: 32,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                        color: AppColors.hijau,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Pilih satu toko untuk mencoba TerasLaris tanpa '
                      'membuat akun.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.45,
                        color: AppColors.abu,
                      ),
                    ),
                    const SizedBox(height: 26),
                    for (var i = 0; i < daftarToko.length; i++)
                      KartuToko(
                        toko: daftarToko[i],
                        dipilih: _terpilih == i,
                        onTap: () => setState(() => _terpilih = i),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton(
                    onPressed: _lanjut,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.hijau,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Lanjut sebagai toko ini',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}