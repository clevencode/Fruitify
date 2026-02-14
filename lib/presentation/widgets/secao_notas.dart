import 'package:flutter/material.dart';

import '../../core/constants.dart';
import 'morphism_box.dart';

/// Seção de notas: barra para ajustar a nota do fruto selecionado no gráfico.
class SecaoNotas extends StatelessWidget {
  const SecaoNotas({
    super.key,
    required this.valores,
    required this.indiceSelecionado,
    required this.onNotaSaved,
  });

  final List<int> valores;
  final int indiceSelecionado;
  final void Function(int index, int novoValor) onNotaSaved;

  @override
  Widget build(BuildContext context) {
    final nota = valores.length > indiceSelecionado
        ? valores[indiceSelecionado].clamp(FrutosConstants.notaMinima, FrutosConstants.notaMaxima)
        : FrutosConstants.notaMinima;
    final theme = Theme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Ajuste sua nota',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 14),
            _BarraNotaMinimalista(
              nota: nota,
              onSave: (v) => onNotaSaved(indiceSelecionado, v),
            ),
          ],
        ),
      ),
    );
  }
}

/// Barra de ajuste com botão salvar dentro. Salva só ao clicar no botão.
class _BarraNotaMinimalista extends StatefulWidget {
  const _BarraNotaMinimalista({required this.nota, required this.onSave});

  final int nota;
  final void Function(int) onSave;

  @override
  State<_BarraNotaMinimalista> createState() => _BarraNotaMinimalistaState();
}

class _BarraNotaMinimalistaState extends State<_BarraNotaMinimalista> {
  static const double _trackHeight = 12;
  static const double _thumbRadius = 20;
  static const double _saveBtnSize = 48;
  static const double _trackRadius = _trackHeight / 2;

  int? _draftValue;

  int get _displayValue {
    final v = _draftValue ?? widget.nota;
    return v.clamp(FrutosConstants.notaMinima, FrutosConstants.notaMaxima);
  }

  @override
  void didUpdateWidget(covariant _BarraNotaMinimalista oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.nota != widget.nota) _draftValue = null;
  }

  int _valorFromPosition(double dx, double trackWidth) {
    final t = (dx / trackWidth).clamp(0.0, 1.0);
    return (t * 4).round().clamp(0, 4) + 1;
  }

  void _handleSave() {
    widget.onSave(_displayValue);
    setState(() => _draftValue = null);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final value = (_displayValue - 1) / 4.0;

    return MorphismBox(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      borderRadius: 999,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final trackWidth = constraints.maxWidth - _thumbRadius * 2 - 8;
                    final thumbCenter = _thumbRadius + 4 + value * trackWidth;

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragUpdate: (d) {
                        final box = context.findRenderObject() as RenderBox?;
                        if (box == null) return;
                        final local = box.globalToLocal(d.globalPosition);
                        final tx = (local.dx - _thumbRadius - 4).clamp(
                          0.0,
                          trackWidth,
                        );
                        final v = _valorFromPosition(tx, trackWidth);
                        setState(() => _draftValue = v);
                      },
                      onHorizontalDragStart: (d) {
                        final box = context.findRenderObject() as RenderBox?;
                        if (box == null) return;
                        final local = box.globalToLocal(d.globalPosition);
                        final tx = (local.dx - _thumbRadius - 4).clamp(
                          0.0,
                          trackWidth,
                        );
                        final v = _valorFromPosition(tx, trackWidth);
                        setState(() => _draftValue = v);
                      },
                      onTapDown: (d) {
                        final box = context.findRenderObject() as RenderBox?;
                        if (box == null) return;
                        final local = box.globalToLocal(d.globalPosition);
                        final tx = (local.dx - _thumbRadius - 4).clamp(
                          0.0,
                          trackWidth,
                        );
                        final v = _valorFromPosition(tx, trackWidth);
                        setState(() => _draftValue = v);
                      },
                      child: SizedBox(
                        height: _trackHeight + _thumbRadius * 2,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.centerLeft,
                          children: [
                            // Track: centro na linha central do container (alinhado à linha vermelha)
                            Positioned(
                              left: _thumbRadius + 4,
                              right: _thumbRadius + 4,
                              bottom: 20,
                              child: Stack(
                                alignment: Alignment.centerLeft,
                                children: [
                                  Container(
                                    height: _trackHeight,
                                    decoration: BoxDecoration(
                                      color: cs.outlineVariant.withValues(alpha: 0.4),
                                      borderRadius: BorderRadius.circular(_trackRadius),
                                    ),
                                  ),
                                  FractionallySizedBox(
                                    widthFactor: value.clamp(0.0, 1.0),
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      height: _trackHeight,
                                      decoration: BoxDecoration(
                                        color: cs.primary,
                                        borderRadius: BorderRadius.circular(_trackRadius),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Thumb: centro alinhado ao centro da track (linha vermelha)
                            Positioned(
                              left: thumbCenter - _thumbRadius,
                              bottom: 6,
                              child: Container(
                                width: _thumbRadius * 2,
                                height: _thumbRadius * 2,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: cs.surfaceContainerLowest,
                                  border: Border.all(color: cs.primary, width: 1.5),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '$_displayValue',
                                  style: TextStyle(
                                    color: cs.onSurface,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _handleSave,
              customBorder: const CircleBorder(),
              child: Container(
                width: _saveBtnSize,
                height: _saveBtnSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: cs.primary,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.check_circle_outline_rounded,
                  color: cs.onPrimary,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

