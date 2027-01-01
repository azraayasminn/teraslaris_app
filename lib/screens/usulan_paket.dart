import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:teraslaris_app/screens/ringkasan_tawaran.dart';
import 'package:teraslaris_app/theme/app_colors.dart';
import 'package:teraslaris_app/widgets/tawaran_umum.dart';

// ==================== LAYAR 5: USULAN PAKET ====================

class UsulanPaketScreen extends StatefulWidget {
  const UsulanPaketScreen({super.key});

  @override
  State<UsulanPaketScreen> createState() => _UsulanPaketScreenState();
}

class _UsulanPaketScreenState extends State<UsulanPaketScreen> {
  int _mitra = 10000;
  late String _pesan = pesanAwal(_mitra);
  bool _mengirim = false;

  Future<String?> _dialogIsi(String judul, String awal, {bool angka = false}) {
    var isi = awal;
    return showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(judul),
        content: TextFormField(
          initialValue: awal,
          autofocus: true,
          maxLines: angka ? 1 : 4,
          keyboardType: angka ? TextInputType.number : TextInputType.multiline,
          onChanged: (v) => isi = v,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c), child: const Text('Batal')),
          TextButton(
              onPressed: () => Navigator.pop(c, isi),
              child: const Text('Simpan')),
        ],
      ),
    );
  }

  Future<void> _ubahBagian() async {
    final hasil =
        await _dialogIsi('Bagian mitra (Rp)', '$_mitra', angka: true);
    if (hasil == null || !mounted) return;
    final n = int.tryParse(hasil);
    if (n == null || n < 0 || n > hargaPaket) {
      info(context, 'Isi angka antara 0 dan $hargaPaket');
      return;
    }
    setState(() {
      _mitra = n;
      _pesan = pesanAwal(n);
    });
  }

  Future<void> _ubahPesan() async {
    final hasil = await _dialogIsi('Pesan WhatsApp', _pesan);
    if (hasil != null && mounted) setState(() => _pesan = hasil);
  }

  Future<void> _setujui() async {
    setState(() => _mengirim = true);
    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) =>
            RingkasanTawaranScreen(mitra: _mitra, pesan: _pesan),
        transitionsBuilder: (_, a, __, anak) =>
            FadeTransition(opacity: a, child: anak),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        foregroundColor: AppColors.hijau,
        title: Text('Asisten AI', style: gayaTebal.copyWith(fontSize: 15)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Foto membesar pelan saat layar dibuka
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.92, end: 1),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutBack,
            builder: (_, s, anak) => Transform.scale(scale: s, child: anak),
            child: gambarPaket(double.infinity, 150),
          ),
          const SizedBox(height: 14),
          Muncul(
            1,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('✦ Usulan paket', style: gayaKecil),
                Text('Paket Ngopi Sore', style: gayaTebal.copyWith(fontSize: 24)),
                const Text('Es kopi susu + roti bakar', style: gayaKecil),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Muncul(
            2,
            Container(
              decoration: kotak(AppColors.hijauMuda),
              child: ListTile(
                leading: const Icon(Icons.storefront, color: AppColors.hijau),
                title: Text('Roti Bu Sari · 120 m',
                    style: gayaTebal.copyWith(fontSize: 14)),
                subtitle: const Text('Ramai 15.00–17.00', style: gayaKecil),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Muncul(3, _rincian()),
          const SizedBox(height: 12),
          Muncul(
            4,
            Container(
              padding: const EdgeInsets.all(14),
              decoration: kotak(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Expanded(
                        child: Text('Pesan WhatsApp', style: gayaTebal)),
                    TextButton(
                        onPressed: _ubahPesan, child: const Text('Edit')),
                  ]),
                  Text(_pesan, style: gayaKecil),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    style: gayaTombol(false),
                    onPressed:
                        _mengirim ? null : () => Navigator.maybePop(context),
                    child: const Text('Tolak'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: OutlinedButton(
                    style: gayaTombol(true),
                    onPressed: _mengirim ? null : _setujui,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: _mengirim
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: AppColors.hijau),
                            )
                          : const Text('✓  Setujui Tawaran'),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 6),
              const Text('Keputusan ada di tangan Anda.', style: gayaKecil),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rincian() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: kotak(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Rincian harga', style: gayaTebal),
          barisRincian(
            'Harga paket',
            Row(mainAxisSize: MainAxisSize.min, children: [
              Text('Rp30.000',
                  style: gayaKecil.copyWith(
                      decoration: TextDecoration.lineThrough)),
              const SizedBox(width: 8),
              // Angka turun dari harga normal ke harga paket
              TweenAnimationBuilder<int>(
                tween: IntTween(begin: 30000, end: hargaPaket),
                duration: const Duration(milliseconds: 1100),
                curve: Curves.easeOut,
                builder: (_, n, __) =>
                    Text(rp(n), style: gayaTebal.copyWith(fontSize: 22)),
              ),
            ]),
          ),
          barisRincian('Bagian Anda', Text(rp(hargaPaket - _mitra), style: gayaTebal)),
          barisRincian(
            'Bagian mitra',
            TextButton.icon(
              onPressed: _ubahBagian,
              icon: const Icon(Icons.edit, size: 14),
              label: Text(rp(_mitra), style: gayaTebal),
            ),
          ),
          barisRincian('Kode voucher', const Text(kodeVoucher, style: gayaTebal)),
        ],
      ),
    );
  }
}