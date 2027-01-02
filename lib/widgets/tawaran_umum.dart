import 'package:flutter/material.dart';
import 'package:teraslaris_app/theme/app_colors.dart';

const fotoPaket = 'assets/images/paket_ngopi_sore.png'; // sesuaikan path
const hargaPaket = 25000;
const kodeVoucher = 'SENJA-SORE25';

String rp(int n) => 'Rp${n.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]}.',
    )}';

String pesanAwal(int mitra) =>
    'Halo Bu Sari, mau buat Paket Ngopi Sore bareng jam 15.00–17.00? '
    '${rp(hargaPaket)}, bagian Ibu ${rp(mitra)}. Kode: $kodeVoucher.';

void info(BuildContext context, String teks) => ScaffoldMessenger.of(context)
  ..hideCurrentSnackBar()
  ..showSnackBar(SnackBar(content: Text(teks)));

const gayaTebal = TextStyle(fontWeight: FontWeight.w800, color: AppColors.hijau);
const gayaKecil = TextStyle(fontSize: 12, color: AppColors.abu);

BoxDecoration kotak([Color warna = Colors.white]) => BoxDecoration(
      color: warna,
      border: Border.all(color: AppColors.garis),
      borderRadius: BorderRadius.circular(14),
    );

ButtonStyle gayaTombol(bool isi) => OutlinedButton.styleFrom(
      backgroundColor: isi ? AppColors.hijau : Colors.white,
      foregroundColor: isi ? Colors.white : AppColors.hijau,
      side: BorderSide(color: isi ? AppColors.hijau : AppColors.garis),
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

Widget gambarPaket(double lebar, double tinggi) => ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Image.asset(
        fotoPaket,
        width: lebar,
        height: tinggi,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: lebar,
          height: tinggi,
          color: AppColors.hijauMuda,
          child: const Icon(Icons.local_cafe, color: AppColors.hijau),
        ),
      ),
    );

Widget barisRincian(String label, Widget nilai) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(children: [
        Text(label, style: gayaKecil),
        const SizedBox(width: 12),
        Expanded(child: Align(alignment: Alignment.centerRight, child: nilai)),
      ]),
    );

/// Muncul bergantian: makin besar [urutan], makin belakangan.
class Muncul extends StatelessWidget {
  const Muncul(this.urutan, this.child, {super.key});
  final int urutan;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 350 + urutan * 120),
      curve: Interval(urutan * 120 / (350 + urutan * 120), 1,
          curve: Curves.easeOutCubic),
      builder: (_, t, anak) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 32 * (1 - t)),
          child: Transform.scale(scale: 0.94 + 0.06 * t, child: anak),
        ),
      ),
      child: child,
    );
  }
}