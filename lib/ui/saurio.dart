import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

enum SaurioMood { idle, wave, nod, hop, cheer }

/// Saurio, der freundliche Dino. Selbst gezeichnet, mit einfachen Animationen.
class Saurio extends StatefulWidget {
  const Saurio({super.key, this.mood = SaurioMood.idle, this.size = 160});

  final SaurioMood mood;
  final double size;

  @override
  State<Saurio> createState() => _SaurioState();
}

class _SaurioState extends State<Saurio> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(Saurio old) {
    super.didUpdateWidget(old);
    if (old.mood != widget.mood) _sync();
  }

  void _sync() {
    _c.stop();
    if (widget.mood == SaurioMood.idle) {
      _c.value = 0;
      _c.repeat(reverse: true);
    } else {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) =>
            CustomPaint(painter: _SaurioPainter(widget.mood, _c.value)),
      ),
    );
  }
}

class _SaurioPainter extends CustomPainter {
  _SaurioPainter(this.mood, this.t);

  final SaurioMood mood;
  final double t;

  @override
  void paint(Canvas canvas, Size s) {
    final u = s.width / 100;
    var dy = 0.0;
    var headTilt = 0.0;
    var armAngle = 0.3;
    switch (mood) {
      case SaurioMood.idle:
        dy = -1.5 * u * math.sin(t * math.pi);
      case SaurioMood.hop:
      case SaurioMood.cheer:
        dy = -14 * u * math.sin(t * math.pi * (mood == SaurioMood.cheer ? 2 : 1)).abs();
      case SaurioMood.nod:
        headTilt = 0.25 * math.sin(t * math.pi * 3);
      case SaurioMood.wave:
        armAngle = -1.0 + 0.5 * math.sin(t * math.pi * 6);
    }
    canvas.save();
    canvas.translate(0, dy);

    final green = Paint()..color = const Color(0xFF66BB6A);
    final dark = Paint()..color = const Color(0xFF43A047);
    final belly = Paint()..color = const Color(0xFFDCEDC8);
    final white = Paint()..color = Colors.white;
    final black = Paint()..color = const Color(0xFF263238);
    final pink = Paint()..color = const Color(0xFFF48FB1);

    // Schwanz
    canvas.drawPath(
      Path()
        ..moveTo(22 * u, 72 * u)
        ..quadraticBezierTo(2 * u, 80 * u, 6 * u, 92 * u)
        ..quadraticBezierTo(20 * u, 86 * u, 34 * u, 84 * u)
        ..close(),
      dark,
    );
    // Rückenzacken
    for (var i = 0; i < 4; i++) {
      final x = (30 + i * 10) * u;
      canvas.drawPath(
        Path()
          ..moveTo(x, (52 + i * 3) * u)
          ..lineTo(x + 5 * u, (42 + i * 3) * u)
          ..lineTo(x + 10 * u, (54 + i * 3) * u)
          ..close(),
        pink,
      );
    }
    // Füße
    canvas.drawOval(Rect.fromLTWH(32 * u, 86 * u, 16 * u, 9 * u), dark);
    canvas.drawOval(Rect.fromLTWH(54 * u, 86 * u, 16 * u, 9 * u), dark);
    // Körper und Bauch
    canvas.drawOval(Rect.fromLTWH(22 * u, 46 * u, 56 * u, 46 * u), green);
    canvas.drawOval(Rect.fromLTWH(34 * u, 56 * u, 32 * u, 32 * u), belly);
    // Arm
    canvas.save();
    canvas.translate(72 * u, 62 * u);
    canvas.rotate(armAngle);
    canvas.drawOval(Rect.fromLTWH(-2 * u, -4 * u, 18 * u, 9 * u), dark);
    canvas.restore();
    // Kopf
    canvas.save();
    canvas.translate(52 * u, 34 * u);
    canvas.rotate(headTilt);
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 52 * u, height: 44 * u), green);
    // Augen
    for (final x in [-10.0, 10.0]) {
      canvas.drawCircle(Offset(x * u, -4 * u), 7 * u, white);
      canvas.drawCircle(Offset(x * u + 1.5 * u, -3 * u), 3.4 * u, black);
    }
    // Wangen und Lächeln
    canvas.drawCircle(Offset(-17 * u, 6 * u), 4 * u, pink..color = const Color(0x88F48FB1));
    canvas.drawCircle(Offset(17 * u, 6 * u), 4 * u, pink);
    canvas.drawArc(Rect.fromCenter(center: Offset(0, 6 * u), width: 18 * u, height: 12 * u),
        0.2, math.pi - 0.4, false,
        Paint()
          ..color = const Color(0xFF263238)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2 * u
          ..strokeCap = StrokeCap.round);
    canvas.restore();
    canvas.restore();
  }

  @override
  bool shouldRepaint(_SaurioPainter old) => old.t != t || old.mood != mood;
}
