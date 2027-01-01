import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

// Data sementara. Nanti diganti hasil POST /api/agent/plan.
const _hargaNormal = 30000;
const _hargaPaket = 25000;

class UsulanAiScreen extends StatefulWidget {
  const UsulanAiScreen({super.key});

  @override
  State<UsulanAiScreen> createState() => _UsulanAiScreenState();
}

class _UsulanAiScreenState extends State<UsulanAiScreen> {
  final _bagianAnda = TextEditingController(text: '15000');
  final _bagianMitra = TextEditingController(text: '10000');
  final _pesan = TextEditingController(
    text: 'Halo Bu Sari, mau buat Paket Ngopi Sore bareng jam 15.00–17.00? '
        'Es kopi susu + roti bakar Rp25.000, bagian Ibu Rp10.000. '
        'Kode: SENJA-SORE25.',
  );

  @override
  void dispose() {
    _bagianAnda.dispose();
    _bagianMitra.dispose();
    _pesan.dispose();
    super.dispose();
  }

  // 25000 menjadi Rp25.000
  String _rupiah(int angka) {
    final teks = angka.toString().replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
    return 'Rp$teks';
  }

  void _info(String isi) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(isi)));
  }

  void _setujui() {
    final total = (int.tryParse(_bagianAnda.text) ?? 0) +
        (int.tryParse(_bagianMitra.text) ?? 0);
    if (total != _hargaPaket) {
      _info('Total kedua bagian harus ${_rupiah(_hargaPaket)}');
      return;
    }
    // TODO: pindah ke layar Disetujui
    _info('Disetujui. Layar berikutnya belum dibuat.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text('Usulan AI',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.hijau)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset('assets/images/paket.jpg',
                height: 140, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          const Text('Paket Ngopi Sore',
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.hijau)),
          const Text('Es kopi susu + roti bakar',
              style: TextStyle(fontSize: 15, color: AppColors.abu)),
          const SizedBox(height: 24),
          _kartu(const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Roti Bu Sari · 120 m',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              SizedBox(height: 4),
              Text('Ramai 15.00–17.00, pas saat kedai sepi.',
                  style: TextStyle(fontSize: 13, color: AppColors.abu)),
            ],
          )),
          const SizedBox(height: 24),
          _kartu(Column(
            children: [
              Row(
                children: [
                  const Expanded(child: Text('Harga paket')),
                  Text(_rupiah(_hargaNormal),
                      style: const TextStyle(
                          color: AppColors.abu,
                          decoration: TextDecoration.lineThrough)),
                  const SizedBox(width: 10),
                  Text(_rupiah(_hargaPaket),
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.hijau)),
                ],
              ),
              const SizedBox(height: 16),
              _isianUang('Bagian Anda', _bagianAnda),
              const SizedBox(height: 12),
              _isianUang('Bagian mitra', _bagianMitra),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(child: Text('Kode voucher')),
                  Text('SENJA-SORE25',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.cokelat)),
                ],
              ),
            ],
          )),
          const SizedBox(height: 24),
          TextField(
            controller: _pesan,
            maxLines: null, // tinggi mengikuti isi pesan
            style: const TextStyle(fontSize: 14, height: 1.6),
            decoration: InputDecoration(
              labelText: 'Pesan WhatsApp',
              suffixIcon: const Icon(Icons.edit_outlined),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FilledButton.icon(
                onPressed: _setujui,
                icon: const Icon(Icons.check),
                label: const Text('Setujui Tawaran'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.hijau,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tolak',
                    style: TextStyle(color: AppColors.hijau)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _kartu(Widget isi) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.garis),
        borderRadius: BorderRadius.circular(16),
      ),
      child: isi,
    );
  }

  Widget _isianUang(String label, TextEditingController isi) {
    return TextField(
      controller: isi,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: label,
        prefixText: 'Rp ',
        suffixIcon: const Icon(Icons.edit_outlined, size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
