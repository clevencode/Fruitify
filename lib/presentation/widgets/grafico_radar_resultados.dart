import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants.dart';

/// Gráfico de radar com as notas dos 9 frutos (1 a 5).
/// Layout adaptado para mobile (compacto) e web (maior, com rótulos).
class GraficoRadarResultados extends StatelessWidget {
  const GraficoRadarResultados({
    super.key,
    required this.valores,
    this.size,
    this.isWeb = false,
  });

  final List<int> valores;
  final double? size;
  final bool isWeb;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final side = size ?? (isWeb ? 320.0 : 260.0);

    return SizedBox(
      width: side,
      height: side,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: Size(side, side),
            painter: _RadarChartPainter(
              valores: valores,
              color: cs.primary,
              gridColor: cs.outlineVariant.withValues(alpha: 0.4),
              textColor: cs.onSurface,
              labelStyle: theme.textTheme.bodySmall,
              labelBoxColor: cs.surfaceContainerHigh,
              showLabels: isWeb,
            ),
          ),
          if (!isWeb) ..._buildMobileIcons(side, cs),
        ],
      ),
    );
  }

  List<Widget> _buildMobileIcons(double side, ColorScheme cs) {
    final cx = side / 2;
    final cy = side / 2;
    final radius = math.min(cx, cy) * 0.78;
    final labelRadius = radius * 1.08;
    const iconSize = 20.0;
    const numEixos = 9;

    const boxSize = 28.0;
    return List.generate(numEixos, (i) {
      final angle = (i / numEixos) * 2 * math.pi - math.pi / 2;
      final x = cx + labelRadius * math.cos(angle);
      final y = cy + labelRadius * math.sin(angle);
      return Positioned(
        left: x - boxSize / 2,
        top: y - boxSize / 2,
        child: Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: cs.surfaceContainerHigh,
            shape: BoxShape.circle,
            border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5), width: 0.5),
          ),
          alignment: Alignment.center,
          child: Icon(
            FrutosConstants.iconesFrutos[i],
            size: iconSize,
            color: cs.primary,
          ),
        ),
      );
    });
  }
}

class _RadarChartPainter extends CustomPainter {
  _RadarChartPainter({
    required this.valores,
    required this.color,
    required this.gridColor,
    required this.textColor,
    this.labelStyle,
    this.labelBoxColor,
    this.showLabels = true,
  });

  final List<int> valores;
  final Color color;
  final Color gridColor;
  final Color textColor;
  final TextStyle? labelStyle;
  final Color? labelBoxColor;
  final bool showLabels;

  static const double _labelPaddingH = 8;
  static const double _labelPaddingV = 4;
  static const double _labelRadius = 12;

  static const int _numEixos = 9;
  static const double _minVal = 1;
  static const double _maxVal = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = math.min(cx, cy) * 0.78;

    // Grade de fundo (níveis 1 a 5), com raio mínimo para nível 1
    const innerFraction = 0.18;
    final gridPaint = Paint()
      ..color = gridColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    for (var level = 1; level <= 5; level++) {
      final t = (level - _minVal) / (_maxVal - _minVal);
      final r = radius * (innerFraction + t * (1 - innerFraction));
      final points = <Offset>[];
      for (var i = 0; i < _numEixos; i++) {
        final angle = _angleForIndex(i);
        points.add(Offset(
          cx + r * math.cos(angle),
          cy + r * math.sin(angle),
        ));
      }
      for (var i = 0; i < points.length; i++) {
        canvas.drawLine(
          points[i],
          points[(i + 1) % points.length],
          gridPaint,
        );
      }
    }

    // Eixos do centro para fora
    for (var i = 0; i < _numEixos; i++) {
      final angle = _angleForIndex(i);
      canvas.drawLine(
        Offset(cx, cy),
        Offset(
          cx + radius * math.cos(angle),
          cy + radius * math.sin(angle),
        ),
        gridPaint,
      );
    }

    // Polígono das notas (preenchido). Nota 1 = raio mínimo, 5 = raio máximo.
    final dataPoints = <Offset>[];
    for (var i = 0; i < _numEixos; i++) {
      final v = i < valores.length
          ? valores[i].clamp(FrutosConstants.notaMinima, FrutosConstants.notaMaxima)
          : FrutosConstants.notaMinima;
      final t = (v - _minVal) / (_maxVal - _minVal);
      final r = radius * (innerFraction + t * (1 - innerFraction));
      final angle = _angleForIndex(i);
      dataPoints.add(Offset(
        cx + r * math.cos(angle),
        cy + r * math.sin(angle),
      ));
    }

    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path()..addPolygon(dataPoints, true);
    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);

    // Ponto em cada vértice marcando a nota
    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    const dotRadius = 5.0;
    for (final p in dataPoints) {
      canvas.drawCircle(p, dotRadius, dotPaint);
      canvas.drawCircle(p, dotRadius, Paint()..color = color.withValues(alpha: 0.3)..style = PaintingStyle.stroke..strokeWidth = 1.5);
    }

    // Rótulos (nome do fruto no eixo)
    if (showLabels && labelStyle != null) {
      for (var i = 0; i < _numEixos; i++) {
        final angle = _angleForIndex(i);
        final labelRadius = radius * 1.08;
        final x = cx + labelRadius * math.cos(angle);
        final y = cy + labelRadius * math.sin(angle);
        final nome = i < FrutosConstants.frutos.length
            ? FrutosConstants.frutos[i]
            : '';
        _drawLabelInBox(canvas, nome, Offset(x, y), angle, labelStyle!.copyWith(color: textColor));
      }
    }
  }

  double _angleForIndex(int i) {
    return (i / _numEixos) * 2 * math.pi - math.pi / 2;
  }

  void _drawLabelInBox(Canvas canvas, String text, Offset position, double angle, TextStyle style) {
    final span = TextSpan(text: text, style: style);
    final tp = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: 120);

    final w = tp.width + _labelPaddingH * 2;
    final h = tp.height + _labelPaddingV * 2;
    final left = position.dx - w / 2;
    var top = position.dy - h / 2;
    if (angle > math.pi / 2 && angle < 3 * math.pi / 2) {
      top -= h * 0.2;
    } else {
      top += h * 0.2;
    }

    if (labelBoxColor != null) {
      final rrect = RRect.fromRectAndRadius(
        Rect.fromLTWH(left, top, w, h),
        const Radius.circular(_labelRadius),
      );
      canvas.drawRRect(rrect, Paint()..color = labelBoxColor!);
    }

    tp.paint(canvas, Offset(left + _labelPaddingH, top + _labelPaddingV));
  }

  @override
  bool shouldRepaint(covariant _RadarChartPainter oldDelegate) {
    return oldDelegate.valores != valores ||
        oldDelegate.color != color ||
        oldDelegate.labelBoxColor != labelBoxColor ||
        oldDelegate.showLabels != showLabels;
  }
}
