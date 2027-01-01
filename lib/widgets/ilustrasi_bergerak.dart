import 'package:flutter/material.dart';

// Kubah cream diam, hanya orangnya yang naik-turun di dalamnya.
class IlustrasiBergerak extends StatefulWidget {
  const IlustrasiBergerak({super.key});

  @override
  State<IlustrasiBergerak> createState() => _IlustrasiBergerakState();
}

class _IlustrasiBergerakState extends State<IlustrasiBergerak>
    with SingleTickerProviderStateMixin {
  late final AnimationController _jam = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  late final Animation<double> _naik =
      CurvedAnimation(parent: _jam, curve: Curves.easeInOut);

  @override
  void dispose() {
    _jam.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(80.5)),
      child: Container(
        width: 161,
        height: 181,
        color: const Color(0xFFF4DE9D), // latar cream, tidak bergerak
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _naik,
              builder: (_, orang) => Positioned(
                left: 0,
                // selalu sedikit di bawah tepi, jadi tidak pernah ada celah
                bottom: -11 + 9 * _naik.value,
                child: orang!,
              ),
              child: Image.asset('assets/images/orang.png',
                  width: 161, height: 181),
            ),
          ],
        ),
      ),
    );
  }
}
