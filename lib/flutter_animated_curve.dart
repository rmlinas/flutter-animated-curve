import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// A gradient sparkline. Samples are fractions, clipped to the range 0–1.
class AnimatedSparkline extends StatelessWidget {
  AnimatedSparkline({
    super.key,
    required List<double> samples,
    required this.label,
    Set<int> markers = const {},
    this.duration = const Duration(milliseconds: 650),
    this.start = const Color(0xFF3F51B5),
    this.end = const Color(0xFF009688),
  })  : samples = List<double>.unmodifiable(samples),
        markers = Set<int>.unmodifiable(markers) {
    if (samples.any((value) => !value.isFinite)) {
      throw ArgumentError('Samples must be finite');
    }
  }

  final List<double> samples;
  final Set<int> markers;
  final String label;
  final Duration duration;
  final Color start;
  final Color end;

  @override
  Widget build(BuildContext context) {
    if (samples.isEmpty) return const SizedBox.shrink();
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return Semantics(
      label: label,
      image: true,
      child: TweenAnimationBuilder<double>(
        key: ValueKey(Object.hashAll(samples)),
        tween: Tween<double>(begin: 0, end: 1),
        duration: reduce ? Duration.zero : duration,
        curve: Curves.easeInOutCubic,
        builder: (_, progress, child) => CustomPaint(
          size: const Size(300, 120),
          painter: _Line(samples, markers, start, end, progress),
        ),
      ),
    );
  }
}

class _Line extends CustomPainter {
  _Line(this.values, this.markers, this.start, this.end, this.progress);

  final List<double> values;
  final Set<int> markers;
  final Color start;
  final Color end;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.shortestSide <= 10 || progress <= 0) return;
    final area = (Offset.zero & size).deflate(5);
    Offset point(int i) {
      final fraction = values.length == 1 ? 0.5 : i / (values.length - 1);
      return Offset(area.left + fraction * area.width,
          area.bottom - values[i].clamp(0.0, 1.0).toDouble() * area.height);
    }

    final brush = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..shader = LinearGradient(colors: [start, end]).createShader(area);
    var previous = point(0);
    final path = Path()..moveTo(previous.dx, previous.dy);
    for (var i = 1; i < values.length; i++) {
      final next = point(i);
      final mid = (previous.dx + next.dx) / 2;
      path.cubicTo(mid, previous.dy, mid, next.dy, next.dx, next.dy);
      previous = next;
    }
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width * progress, size.height));
    canvas.drawPath(path, brush);
    brush.style = PaintingStyle.fill;
    for (final i in values.length == 1 ? const <int>{0} : markers) {
      if (i >= 0 && i < values.length) canvas.drawCircle(point(i), 4, brush);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Line old) =>
      progress != old.progress ||
      start != old.start ||
      end != old.end ||
      !listEquals(values, old.values) ||
      !setEquals(markers, old.markers);
}
