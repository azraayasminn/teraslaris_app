import 'beranda_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import 'package:teraslaris_app/widgets/kartu_toko.dart';
import 'package:teraslaris_app/widgets/label_contoh.dart';
import '../data/data_toko.dart';
import '../widgets/transisi_air.dart';
import '../widgets/logo_toko.dart';
import '../widgets/muncul_bertahap.dart';

class PilihTokoScreen extends StatefulWidget {
  const PilihTokoScreen({super.key});

  @override
  State<PilihTokoScreen> createState() => _PilihTokoScreenState();
}

class _PilihTokoScreenState extends State<PilihTokoScreen> {
  int _terpilih = 0;
  final _kunciTombol = GlobalKey();

  void _lanjut() {
    final kotak = _kunciTombol.currentContext!.findRenderObject() as RenderBox;
    final kunciHeader = GlobalKey();
    Navigator.push(
      context,
      ruteTumpah(
        tombol: kotak.localToGlobal(Offset.zero) & kotak.size,
        kunciHeader: kunciHeader,
        halaman: BerandaScreen(
          toko: daftarToko[_terpilih],
          kunciHeader: kunciHeader,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          minimum: const EdgeInsets.only(top: 24, bottom: 8),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  children: [
                    const Row(
                      children: [
                        SizedBox(
                          width: 30,
                          height: 30,
                          child: Hero(tag: 'logo', child: LogoToko(ukuran: 30)),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'TerasLaris',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.hijau,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 46),
                    const MunculBertahap(
                      urutan: 0,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: LabelContoh(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const MunculBertahap(urutan: 1, child: Text(
                      'Masuk sebagai toko mana?',
                      style: TextStyle(
                        fontSize: 32,
                        height: 1.18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                        color: AppColors.hijau,
                      ),
                    )),
                    const SizedBox(height: 12),
                    const MunculBertahap(urutan: 2, child: Text(
                      'Pilih satu toko untuk mencoba TerasLaris tanpa '
                      'membuat akun.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.55,
                        letterSpacing: 0,
                        color: AppColors.abu,
                      ),
                    )),
                    const SizedBox(height: 26),
                    for (var i = 0; i < daftarToko.length; i++)
                      MunculBertahap(
                        urutan: 3 + i,
                        child: KartuToko(
                          toko: daftarToko[i],
                          dipilih: _terpilih == i,
                          onTap: () => setState(() => _terpilih = i),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    key: _kunciTombol,
                    onPressed: _lanjut,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.hijau,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Lanjut sebagai toko ini',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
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