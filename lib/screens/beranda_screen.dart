import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/toko.dart';
import '../theme/app_colors.dart';
import '../widgets/ikon_garis.dart';
import '../widgets/muncul_bertahap.dart';
import '../widgets/ilustrasi_bergerak.dart';
import '../widgets/logo_toko.dart';
import '../widgets/transisi_halaman.dart';
import 'usulan_paket.dart';

// Data sementara. Nanti diganti data dari server oleh Mobile 2.
const _mitra = [
  (nama: 'Roti Bu Sari', jam: '15.00–17.00', jarak: '120 m', foto: 'roti'),
  (nama: 'Gorengan Pak Budi', jam: '16.00–18.00', jarak: '250 m', foto: 'gorengan'),
  (nama: 'Kue Melati', jam: '07.00–10.00', jarak: '400 m', foto: 'kue'),
];

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key, required this.toko, this.kunciHeader});

  final Key? kunciHeader; // untuk mengukur tinggi header saat transisi

  final Toko toko;

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  final _perintah = TextEditingController();

  @override
  void dispose() {
    _perintah.dispose();
    super.dispose();
  }

  void _kirim() {
    FocusScope.of(context).unfocus();
    Navigator.push(context, transisiNaik(const UsulanPaketScreen()));
  }

  // Teks contoh, berbeda untuk tiap jenis toko
  ({String judul, String jam, String tempat, String saran}) get _data {
    if (widget.toko.nama.contains('Sarapan')) {
      return (
        judul: 'Nasi bungkus berlebih',
        jam: 'Jam sepi 10.00–12.00',
        tempat: 'warung',
        saran: 'Habiskan nasi bungkus siang ini',
      );
    }
    if (widget.toko.nama.contains('Jus')) {
      return (
        judul: 'Stok buah berlebih',
        jam: 'Jam sepi 09.00–11.00',
        tempat: 'toko',
        saran: 'Habiskan stok buah pagi ini',
      );
    }
    return (
      judul: 'Stok susu berlebih',
      jam: 'Jam sepi 15.00–17.00',
      tempat: 'kedai',
      saran: 'Habiskan stok susu sore ini',
    );
  }

  static TextStyle _gaya(double ukuran, FontWeight tebal, Color warna,
          [double tinggi = 1.3]) =>
      TextStyle(
        fontSize: ukuran,
        fontWeight: tebal,
        color: warna,
        height: tinggi,
        leadingDistribution: TextLeadingDistribution.even,
      );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light
          .copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                // tanpa pantulan, supaya tidak ada celah putih di atas header
                physics: const ClampingScrollPhysics(),
                children: [
                  _header(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        MunculBertahap(
                            tungguTransisi: true,
                            urutan: 2,
                            child: _kartuStok()),
                        const SizedBox(height: 20),
                        MunculBertahap(
                            tungguTransisi: true,
                            urutan: 3,
                            child: _judulMitra()),
                        const SizedBox(height: 12),
                        for (final (i, m) in _mitra.indexed)
                          MunculBertahap(
                            tungguTransisi: true,
                            urutan: 4 + i,
                            child:
                                _kartuMitra(m.nama, m.jam, m.jarak, m.foto),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            MunculBertahap(
                tungguTransisi: true, urutan: 6, child: _kotakPerintah()),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            key: widget.kunciHeader,
            decoration: const BoxDecoration(
              color: AppColors.hijau,
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20,
              math.max(MediaQuery.paddingOf(context).top, 24) + 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MunculBertahap(
                tungguTransisi: true,
                urutan: 0,
                child: Row(
                  children: [
                    const LogoToko(ukuran: 30),
                    const SizedBox(width: 10),
                    Text('TerasLaris',
                        style: _gaya(17, FontWeight.w700, Colors.white)),
                  ],
                ),
              ),
              const SizedBox(height: 17),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: MunculBertahap(
                      tungguTransisi: true,
                      urutan: 1,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Halo, Kak!',
                                style: _gaya(
                                    16, FontWeight.w500, AppColors.kuning)),
                            const SizedBox(height: 6),
                            Text(widget.toko.nama,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: _gaya(
                                    30, FontWeight.w800, Colors.white, 1.17)),
                            const SizedBox(height: 8),
                            Text(
                                'Cari teman bundling\ndi sekitar ${_data.tempat}.',
                                style: _gaya(13, FontWeight.w400,
                                    const Color(0xFFDCE8E2), 1.45)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const MunculBertahap(
                      tungguTransisi: true,
                      urutan: 1,
                      child: IlustrasiBergerak()),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _kartuStok() {
    final ikon = switch (_data.tempat) {
      'warung' => const Icon(Icons.rice_bowl_outlined,
          size: 22, color: AppColors.cokelat),
      'toko' => const Icon(Icons.local_drink_outlined,
          size: 22, color: AppColors.cokelat),
      _ => const IkonGaris(JenisIkon.susu,
          ukuran: 22, warna: AppColors.cokelat),
    };
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.krem,
        border: Border.all(color: AppColors.kuning.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.kuning,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ikon,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_data.judul,
                    style: _gaya(15, FontWeight.w700, AppColors.hijau)),
                const SizedBox(height: 3),
                _barisJam(_data.jam, AppColors.cokelat),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _barisJam(String teks, Color warna) {
    return Row(
      children: [
        Icon(Icons.schedule, size: 13, color: warna),
        const SizedBox(width: 5),
        Flexible(child: Text(teks, style: _gaya(13, FontWeight.w500, warna))),
      ],
    );
  }

  Widget _label(Widget isi) {
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: AppColors.hijauMuda,
        borderRadius: BorderRadius.circular(12),
      ),
      child: isi,
    );
  }

  Widget _judulMitra() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Mitra terdekat',
                  style: _gaya(20, FontWeight.w800, AppColors.hijau)),
            ),
            _label(Center(
              widthFactor: 1,
              child: Text('${_mitra.length} mitra',
                  style: _gaya(12, FontWeight.w600, AppColors.abu)),
            )),
          ],
        ),
        const SizedBox(height: 2),
        Text('Diurutkan dari yang paling dekat.',
            style: _gaya(13, FontWeight.w400, AppColors.abu)),
      ],
    );
  }

  Widget _kartuMitra(String nama, String jam, String jarak, String foto) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(9, 9, 12, 9),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.garis),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/images/$foto.jpg',
                width: 60, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nama, style: _gaya(15, FontWeight.w700, AppColors.hijau)),
                const SizedBox(height: 4),
                _barisJam('Ramai $jam', AppColors.abu),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _label(Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 13, color: AppColors.hijau),
              const SizedBox(width: 4),
              Text(jarak,
                  style: _gaya(12, FontWeight.w600, AppColors.hijau)),
            ],
          )),
        ],
      ),
    );
  }

  Widget _kotakPerintah() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.garis)),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 18),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const IkonGaris(JenisIkon.bintang,
                      ukuran: 15, warna: AppColors.hijau),
                  const SizedBox(width: 7),
                  Text('Asisten AI',
                      style: _gaya(13, FontWeight.w700, AppColors.hijau)),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.fromLTRB(14, 4, 4, 4),
                decoration: BoxDecoration(
                  color: AppColors.hijauMuda,
                  border: Border.all(color: AppColors.garis),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _perintah,
                        onSubmitted: (_) => _kirim(),
                        textInputAction: TextInputAction.send,
                        cursorColor: AppColors.hijau,
                        style: _gaya(14, FontWeight.w500, AppColors.hijau),
                        decoration: InputDecoration.collapsed(
                          hintText: _data.saran,
                          hintStyle:
                              _gaya(14, FontWeight.w500, AppColors.abu),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Tooltip(
                      message: 'Kirim',
                      child: Material(
                        color: AppColors.hijau,
                        borderRadius: BorderRadius.circular(12),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: _kirim,
                          child: const SizedBox(
                            width: 48,
                            height: 44,
                            child: Icon(Icons.arrow_upward,
                                size: 22, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}