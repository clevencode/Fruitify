import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants.dart';

/// Gráfico circular com Amor no centro; outros frutos em volta, todos conectados a ele.
/// Ao clicar no ícone, atualiza a legenda (nome e nota) abaixo do gráfico.
class GraficoCircularAmor extends StatelessWidget {
  const GraficoCircularAmor({
    super.key,
    required this.valores,
    required this.indiceSelecionado,
    required this.onFrutoTap,
    required this.onVersiculoTap,
  });

  final List<int> valores;
  final int indiceSelecionado;
  final void Function(int index) onFrutoTap;
  final void Function(int index) onVersiculoTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    const centerIndex = 0; // Amor
    const centerRadius = 38.0;
    const outerRadius = 28.0;
    const orbitRadius = 118.0;

    final outerIndices = List.generate(9, (i) => i)
        .where((i) => i != centerIndex)
        .toList();

    const size = 300.0;
    const cx = 150.0;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(size, size),
            painter: _LinhasConexaoPainter(
              orbitRadius: orbitRadius,
              color: cs.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          ...List.generate(outerIndices.length, (i) {
            final angle = (i / outerIndices.length) * 2 * math.pi -
                math.pi / 2;
            final x = cx + orbitRadius * math.cos(angle);
            final y = cx + orbitRadius * math.sin(angle);
            final idx = outerIndices[i];
            return Positioned(
              left: x - outerRadius,
              top: y - outerRadius,
              child: _NoFruto(
                index: idx,
                icon: FrutosConstants.iconesFrutos[idx],
                nota: valores.length > idx ? valores[idx] : 0,
                radius: outerRadius,
                color: cs.primary,
                isSelected: indiceSelecionado == idx,
                onTap: () => onFrutoTap(idx),
              ),
            );
          }),
          _NoFruto(
            index: centerIndex,
            icon: FrutosConstants.iconesFrutos[centerIndex],
            nota: valores.length > centerIndex ? valores[centerIndex] : 0,
            radius: centerRadius,
            color: cs.primary,
            isCenter: true,
            isSelected: indiceSelecionado == centerIndex,
            onTap: () => onFrutoTap(centerIndex),
          ),
        ],
      ),
    );
  }
}

class _LinhasConexaoPainter extends CustomPainter {
  _LinhasConexaoPainter({required this.orbitRadius, required this.color});

  final double orbitRadius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < 8; i++) {
      final angle =
          (i / 8) * 2 * math.pi - math.pi / 2;
      final x = cx + orbitRadius * math.cos(angle);
      final y = cy + orbitRadius * math.sin(angle);
      canvas.drawLine(Offset(cx, cy), Offset(x, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NoFruto extends StatelessWidget {
  const _NoFruto({
    required this.index,
    required this.icon,
    required this.nota,
    required this.radius,
    required this.color,
    required this.onTap,
    this.isCenter = false,
    this.isSelected = false,
  });

  final int index;
  final IconData icon;
  final int nota;
  final double radius;
  final Color color;
  final VoidCallback onTap;
  final bool isCenter;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? color : cs.primaryContainer,
          border: Border.all(
            color: color,
            width: isCenter ? 2.5 : (isSelected ? 2.5 : 1.2),
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: isSelected ? 0.35 : 0.12),
              blurRadius: isSelected ? 14 : 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: isCenter ? 32 : 22,
          color: isSelected ? cs.onPrimary : color,
        ),
      ),
    );
  }
}
