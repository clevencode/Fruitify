import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../charts/grafico_circular_amor.dart';
import 'morphism_box.dart';

class SecaoGrafico extends StatelessWidget {
  const SecaoGrafico({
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
    final theme = Theme.of(context);
    final nome = FrutosConstants.frutos[indiceSelecionado];
    final nota = valores.length > indiceSelecionado
        ? valores[indiceSelecionado]
        : 0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Como está seu coração?',
          style: theme.textTheme.titleMedium?.copyWith(
            color: cs.onSurface.withValues(alpha: 0.8),
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        GraficoCircularAmor(
          valores: valores,
          indiceSelecionado: indiceSelecionado,
          onFrutoTap: onFrutoTap,
          onVersiculoTap: onVersiculoTap,
        ),
        const SizedBox(height: 24),
        GestureDetector(
          onTap: () => onVersiculoTap(indiceSelecionado),
          child: MorphismBox(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            borderRadius: 20,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  nome,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: cs.onSurface,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$nota',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: cs.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Toque aqui para ver o versículo',
          style: theme.textTheme.bodySmall?.copyWith(
            color: cs.onSurface.withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}
