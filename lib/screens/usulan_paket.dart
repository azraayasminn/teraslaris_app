import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

  Future<void> _tolak() async {
    HapticFeedback.lightImpact();
    final yakin = await showGeneralDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Tutup',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, __, ___) => const _DialogTolak(),
      transitionBuilder: (_, a, __, anak) => FadeTransition(
        opacity: a,
        child: ScaleTransition(
          scale: Tween(begin: 0.8, end: 1.0).animate(
              CurvedAnimation(parent: a, curve: Curves.easeOutBack)),
          child: anak,
        ),
      ),
    );
    if (yakin != true || !mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.hijau,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        content: const Row(children: [
          Icon(Icons.check_circle, color: AppColors.kuning),
          SizedBox(width: 10),
          Expanded(child: Text('Tawaran ditolak. Tidak ada yang dikirim.')),
        ]),
      ));
    Navigator.maybePop(context);
  }

  Future<void> _setujui() async {
    setState(() => _mengirim = true);
    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.hijau,
        content: Text('Tawaran disetujui'),
      ));
    Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 16,
        title: Row(children: [
          IconButton.outlined(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back, color: AppColors.hijau),
            style: IconButton.styleFrom(
              side: const BorderSide(color: AppColors.garis),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(width: 10),
          Text('Asisten AI', style: gayaTebal.copyWith(fontSize: 16)),
        ]),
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
            child: gambarPaket(double.infinity, 170),
          ),
          const SizedBox(height: 14),
          Muncul(
            1,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.kuning.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('✦ Usulan paket',
                      style: gayaTebal.copyWith(fontSize: 11)),
                ),
                const SizedBox(height: 8),
                Text('Paket Ngopi Sore', style: gayaTebal.copyWith(fontSize: 28)),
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
                        _mengirim ? null : _tolak,
                    child: const Text('Tolak'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: _Denyut(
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
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check, size: 18),
                                SizedBox(width: 8),
                                Text('Setujui Tawaran'),
                              ],
                            ),
                    ),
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
          const Divider(color: AppColors.garis),
          barisRincian(
              'Bagian Anda', Text(rp(hargaPaket - _mitra), style: gayaTebal)),
          barisRincian(
            'Bagian mitra',
            OutlinedButton(
              onPressed: _ubahBagian,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.hijau,
                backgroundColor: AppColors.hijauMuda,
                side: const BorderSide(color: AppColors.garis),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text(rp(_mitra), style: gayaTebal),
                const SizedBox(width: 6),
                const Icon(Icons.edit_outlined, size: 14),
              ]),
            ),
          ),
          const Divider(color: AppColors.garis),
          barisRincian('Kode voucher', const Text(kodeVoucher, style: gayaTebal)),
        ],
      ),
    );
  }
}

/// Membesar-mengecil pelan supaya tombol utama menarik perhatian.
class _Denyut extends StatefulWidget {
  const _Denyut({required this.child});
  final Widget child;

  @override
  State<_Denyut> createState() => _DenyutState();
}

class _DenyutState extends State<_Denyut>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(
        scale: Tween(begin: 1.0, end: 1.03)
            .animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
        child: widget.child,
      );
}

class _DialogTolak extends StatelessWidget {
  const _DialogTolak();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ikon memantul sambil bergoyang
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.elasticOut,
              builder: (_, t, anak) => Transform.rotate(
                angle: (1 - t) * 0.8,
                child: Transform.scale(scale: t, child: anak),
              ),
              child: CircleAvatar(
                radius: 34,
                backgroundColor: AppColors.kuning.withValues(alpha: 0.35),
                child: const Icon(Icons.sentiment_dissatisfied,
                    size: 38, color: AppColors.hijau),
              ),
            ),
            const SizedBox(height: 16),
            Text('Tolak tawaran ini?',
                textAlign: TextAlign.center,
                style: gayaTebal.copyWith(fontSize: 20)),
            const SizedBox(height: 6),
            const Text(
              'Paket Ngopi Sore tidak akan dikirim ke Roti Bu Sari.',
              textAlign: TextAlign.center,
              style: gayaKecil,
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              style: gayaTombol(true),
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Pikir-pikir dulu'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Ya, tolak',
                  style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }
}