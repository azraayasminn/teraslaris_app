import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import 'package:teraslaris_app/widgets/tawaran_umum.dart';

// ==================== LAYAR 6: RINGKASAN TAWARAN ====================

class RingkasanTawaranScreen extends StatelessWidget {
  const RingkasanTawaranScreen(
      {super.key, required this.mitra, required this.pesan});
  final int mitra;
  final String pesan;

  Future<void> _salin(BuildContext context, String teks, String notif) async {
    await Clipboard.setData(ClipboardData(text: teks));
    if (context.mounted) info(context, notif);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text('Ringkasan tawaran', style: gayaTebal.copyWith(fontSize: 15)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Centang memantul
          Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.elasticOut,
              builder: (_, s, anak) => Transform.scale(scale: s, child: anak),
              child: Container(
                width: 64,
                height: 64,
                decoration: kotak(AppColors.hijauMuda),
                child: const Icon(Icons.check,
                    size: 34, color: AppColors.hijau),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text('Tawaran disetujui',
              textAlign: TextAlign.center,
              style: gayaTebal.copyWith(fontSize: 22)),
          const SizedBox(height: 6),
          const Text(
            'Anda sudah setuju. Bagikan tawaran ke Roti Bu Sari '
            'agar mitra bisa menanggapinya.',
            textAlign: TextAlign.center,
            style: gayaKecil,
          ),
          const SizedBox(height: 20),
          Muncul(
            1,
            Container(
              padding: const EdgeInsets.all(14),
              decoration: kotak(),
              child: Column(children: [
                Row(children: [
                  gambarPaket(52, 52),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Paket Ngopi Sore', style: gayaTebal),
                        Text('Es kopi susu + roti bakar', style: gayaKecil),
                      ],
                    ),
                  ),
                ]),
                const Divider(color: AppColors.garis),
                barisRincian('Mitra', const Text('Roti Bu Sari', style: gayaTebal)),
                barisRincian('Harga paket', Text(rp(hargaPaket), style: gayaTebal)),
                barisRincian(
                  'Pembagian',
                  Text('Anda ${rp(hargaPaket - mitra)} · Mitra ${rp(mitra)}',
                      textAlign: TextAlign.right,
                      style: gayaTebal.copyWith(fontSize: 12)),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          Muncul(
            2,
            Container(
              decoration: kotak(AppColors.kuning.withValues(alpha: 0.18)),
              child: ListTile(
                leading: const Icon(Icons.confirmation_number_outlined,
                    color: AppColors.hijau),
                title: const Text('Kode voucher', style: gayaKecil),
                subtitle: Text(kodeVoucher, style: gayaTebal.copyWith(fontSize: 18)),
                trailing: const Icon(Icons.copy, size: 18),
                onTap: () => _salin(context, kodeVoucher, 'Kode voucher disalin'),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Muncul(
            3,
            Column(mainAxisSize: MainAxisSize.min, children: [
              OutlinedButton.icon(
                style: gayaTombol(true),
                icon: const Icon(Icons.chat_outlined, size: 18),
                label: const Text('Kirim ke WhatsApp Mitra'),
                onPressed: () => _salin(
                    context, pesan, 'Pesan disalin, tempel di WhatsApp'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                style: gayaTombol(false),
                icon: const Icon(Icons.download, size: 18),
                label: const Text('Unduh PDF'),
                onPressed: () => info(context, 'Fitur PDF belum tersedia'),
              ),
              TextButton(
                onPressed: () => Navigator.maybePop(context),
                child: const Text('Kembali ke beranda', style: gayaTebal),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}