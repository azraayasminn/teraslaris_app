import 'package:flutter/material.dart';

class Toko {
  final String nama;
  final String deskripsi;
  final String foto;
  final IconData ikon;
  final Color warna;

  const Toko({
    required this.nama,
    required this.deskripsi,
    required this.foto,
    required this.ikon,
    required this.warna,
  });
}