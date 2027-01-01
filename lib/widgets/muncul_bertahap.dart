import 'package:flutter/material.dart';

// Anak muncul sambil naik sedikit. Makin besar urutan, makin belakangan.
class MunculBertahap extends StatefulWidget {
  const MunculBertahap({
    super.key,
    required this.urutan,
    required this.child,
    this.tungguTransisi = false,
  });

  final bool tungguTransisi; // mulai setelah transisi halaman selesai

  final int urutan;
  final Widget child;

  @override
  State<MunculBertahap> createState() => _MunculBertahapState();
}

class _MunculBertahapState extends State<MunculBertahap>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final int _tunda = 150 + widget.urutan * 80; // milidetik
  late final AnimationController _jam = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _tunda + 420),
  );
  Animation<double>? _rute;
  bool _siap = false;
  late final Animation<double> _muncul = CurvedAnimation(
    parent: _jam,
    curve: Interval(_tunda / (_tunda + 420), 1, curve: Curves.easeOutCubic),
  );

  @override
  bool get wantKeepAlive => true; // tidak diulang saat di-scroll

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_siap) return;
    _siap = true;
    if (!widget.tungguTransisi) {
      _jam.forward();
      return;
    }
    // Di frame pertama Flutter menganggap transisi sudah selesai (halaman
    // masih offstage untuk Hero), jadi statusnya dicek setelah frame itu.
    final rute = ModalRoute.of(context)?.animation;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (rute == null || rute.isCompleted) {
        _jam.forward();
      } else {
        _rute = rute..addStatusListener(_saatSelesai);
      }
    });
  }

  void _saatSelesai(AnimationStatus status) {
    if (status == AnimationStatus.completed) _jam.forward();
  }

  @override
  void dispose() {
    _rute?.removeStatusListener(_saatSelesai);
    _jam.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return FadeTransition(
      opacity: _muncul,
      child: AnimatedBuilder(
        animation: _muncul,
        builder: (_, anak) => Transform.translate(
          offset: Offset(0, 18 * (1 - _muncul.value)),
          child: anak,
        ),
        child: widget.child,
      ),
    );
  }
}