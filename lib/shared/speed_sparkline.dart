import 'package:material_ui/material_ui.dart';

/// Compact, accessible speed-trend sparkline.
///
/// Renders recent speed samples as a thin line. The meaning is also conveyed
/// without the chart: a `Semantics` label exposes current + peak speed, so the
/// trend is never communicated by shape alone. No new dependency; `CustomPaint`.
///
/// Returns nothing when there aren't at least two samples (nothing to trend).
class SpeedSparkline extends StatelessWidget {
  const SpeedSparkline({
    super.key,
    required this.samples,
    this.height = 24,
    this.color,
    this.semanticLabel,
  });

  final List<double> samples;
  final double height;
  final Color? color;

  /// Human-readable text alternative, e.g. "Speed trend: current X, peak Y".
  /// When null a minimal label is derived.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    if (samples.length < 2) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final current = samples.last;
    final peak = samples.reduce((a, b) => a > b ? a : b);
    final label =
        semanticLabel ??
        'Speed trend, current ${current.round()}, peak ${peak.round()}';

    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: CustomPaint(
            painter: _SparkPainter(
              samples: samples,
              color: color ?? scheme.primary,
              trackColor: scheme.outlineVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _SparkPainter extends CustomPainter {
  _SparkPainter({
    required this.samples,
    required this.color,
    required this.trackColor,
  });

  final List<double> samples;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (samples.length < 2 || size.width <= 0 || size.height <= 0) return;
    final maxValue = samples.reduce((a, b) => a > b ? a : b);
    final minValue = samples.reduce((a, b) => a < b ? a : b);
    final span = (maxValue - minValue).abs() < 1e-9 ? 1.0 : maxValue - minValue;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final midY = size.height / 2;
    canvas.drawLine(Offset(0, midY), Offset(size.width, midY), trackPaint);

    final path = Path();
    for (var i = 0; i < samples.length; i++) {
      final dx = size.width * i / (samples.length - 1);
      final normalized = (samples[i] - minValue) / span;
      final dy = size.height - normalized * size.height;
      if (i == 0) {
        path.moveTo(dx, dy);
      } else {
        path.lineTo(dx, dy);
      }
    }
    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(_SparkPainter oldDelegate) =>
      oldDelegate.samples != samples ||
      oldDelegate.color != color ||
      oldDelegate.trackColor != trackColor;
}
