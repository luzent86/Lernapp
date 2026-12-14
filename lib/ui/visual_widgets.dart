import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../content/task.dart';

/// Zeigt eine [Visual] in einer quadratischen Fläche der Größe [size].
class VisualView extends StatelessWidget {
  const VisualView(this.visual, {super.key, this.size = 120});

  final Visual visual;
  final double size;

  @override
  Widget build(BuildContext context) {
    return switch (visual) {
      EmojiVisual(:final emoji) => _emoji(emoji, size * 0.7),
      GroupVisual(:final emoji, :final count) => _group(emoji, count),
      ColorVisual(:final argb) => Container(
          width: size * 0.8,
          height: size * 0.8,
          decoration: BoxDecoration(
            color: Color(argb),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black12, width: 3),
          ),
        ),
      ShapeVisual(:final shape, :final argb) => CustomPaint(
          size: Size.square(size * 0.8),
          painter: ShapePainter(shape, Color(argb)),
        ),
      NumberVisual(:final number) => Text('$number',
          style: TextStyle(
              fontSize: size * 0.7,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF2E7D32))),
      LetterVisual(:final letter) => Text(letter,
          style: TextStyle(
              fontSize: size * 0.7,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF6A1B9A))),
      SequenceVisual(:final emojis) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [for (final e in emojis) _emoji(e, size * 0.45)],
        ),
    };
  }

  Widget _emoji(String e, double fontSize) =>
      Text(e, style: TextStyle(fontSize: fontSize));

  Widget _group(String emoji, int count) {
    final perRow = count <= 3 ? count : (count <= 6 ? 3 : 4);
    final cell = math.min(size / 2.6, 44.0);
    final rows = <Widget>[];
    var left = count;
    while (left > 0) {
      final n = math.min(perRow, left);
      rows.add(Row(
        mainAxisSize: MainAxisSize.min,
        children: [for (var i = 0; i < n; i++) _emoji(emoji, cell)],
      ));
      left -= n;
    }
    return Column(mainAxisSize: MainAxisSize.min, children: rows);
  }
}

/// Zeichnet die acht Grundformen als Vektorgrafik.
class ShapePainter extends CustomPainter {
  ShapePainter(this.shape, this.color);

  final ShapeKind shape;
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final fill = Paint()..color = color;
    final edge = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    final w = s.width, h = s.height;
    final path = Path();
    switch (shape) {
      case ShapeKind.kreis:
        path.addOval(Rect.fromLTWH(0, 0, w, h));
      case ShapeKind.oval:
        path.addOval(Rect.fromLTWH(0, h * 0.2, w, h * 0.6));
      case ShapeKind.quadrat:
        path.addRRect(RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.05, h * 0.05, w * 0.9, h * 0.9),
            const Radius.circular(6)));
      case ShapeKind.rechteck:
        path.addRRect(RRect.fromRectAndRadius(
            Rect.fromLTWH(0, h * 0.2, w, h * 0.6), const Radius.circular(6)));
      case ShapeKind.dreieck:
        path
          ..moveTo(w / 2, h * 0.05)
          ..lineTo(w * 0.97, h * 0.92)
          ..lineTo(w * 0.03, h * 0.92)
          ..close();
      case ShapeKind.raute:
        path
          ..moveTo(w / 2, 0)
          ..lineTo(w, h / 2)
          ..lineTo(w / 2, h)
          ..lineTo(0, h / 2)
          ..close();
      case ShapeKind.stern:
        for (var i = 0; i < 10; i++) {
          final r = (i.isEven ? 0.5 : 0.22) * w;
          final a = -math.pi / 2 + i * math.pi / 5;
          final p = Offset(w / 2 + r * math.cos(a), h / 2 + r * math.sin(a));
          i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
        }
        path.close();
      case ShapeKind.herz:
        path
          ..moveTo(w / 2, h * 0.92)
          ..cubicTo(-w * 0.15, h * 0.45, w * 0.15, -h * 0.1, w / 2, h * 0.3)
          ..cubicTo(w * 0.85, -h * 0.1, w * 1.15, h * 0.45, w / 2, h * 0.92)
          ..close();
    }
    canvas.drawPath(path, fill);
    canvas.drawPath(path, edge);
  }

  @override
  bool shouldRepaint(ShapePainter old) => old.shape != shape || old.color != color;
}
