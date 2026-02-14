import 'package:flutter/material.dart';

import '../../core/constants.dart';
import 'morphism_box.dart';

/// Gráfico de barras horizontais: um barra por fruto (escala 1 a 5), mais fácil de ler.
class GraficoBarrasResultados extends StatelessWidget {
  const GraficoBarrasResultados({super.key, required this.valores});

  final List<int> valores;

  static const double _barHeight = 28;
  static const double _maxBarWidth = 200;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return MorphismBox(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...List.generate(FrutosConstants.frutos.length, (i) {
            final nome = FrutosConstants.frutos[i];
            final nota = i < valores.length
                ? valores[i].clamp(
                    FrutosConstants.notaMinima,
                    FrutosConstants.notaMaxima,
                  )
                : FrutosConstants.notaMinima;
            final frac = (nota - 1) / 4;
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 36,
                    height: 36,
                    child: Icon(
                      FrutosConstants.iconesFrutos[i],
                      color: cs.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 110,
                    child: Text(
                      nome,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: cs.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.maxWidth.clamp(0.0, _maxBarWidth);
                        return SizedBox(
                          height: _barHeight,
                          child: Stack(
                            alignment: Alignment.centerLeft,
                            children: [
                              Container(
                                height: _barHeight,
                                width: w,
                                decoration: BoxDecoration(
                                  color: cs.primaryContainer.withValues(alpha: 0.5),
                                  borderRadius: BorderRadius.circular(_barHeight / 2),
                                ),
                              ),
                              Container(
                                height: _barHeight - 4,
                                width: w * (0.2 + 0.8 * frac),
                                margin: const EdgeInsets.only(left: 2),
                                decoration: BoxDecoration(
                                  color: cs.primary,
                                  borderRadius: BorderRadius.circular((_barHeight - 4) / 2),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 24,
                    child: Text(
                      '$nota',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: cs.primary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
