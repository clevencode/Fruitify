import 'package:flutter/material.dart';

import '../widgets/grafico_barras_resultados.dart';
import '../widgets/morphism_box.dart';

/// Seção principal contendo o resultado das notas dos frutos.
class ResultadosScreen extends StatelessWidget {
  const ResultadosScreen({super.key, required this.valores});

  final List<int> valores;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final media = valores.isEmpty
        ? 0.0
        : valores.reduce((a, b) => a + b) / valores.length;
    final mediaClamp = media.clamp(1.0, 5.0);
    final isWide = MediaQuery.sizeOf(context).width > 600;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Resultados',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: isWide ? _buildWebLayout(context, mediaClamp, theme, cs) : _buildMobileLayout(context, mediaClamp, theme, cs),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, double mediaClamp, ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        MorphismBox(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Text(
                'Média geral',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: cs.onSurface.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                mediaClamp.toStringAsFixed(1),
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: cs.primary,
                ),
              ),
              Text(
                'de 5',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Notas por fruto',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        GraficoBarrasResultados(valores: valores),
      ],
    );
  }

  Widget _buildWebLayout(BuildContext context, double mediaClamp, ThemeData theme, ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        MorphismBox(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Text(
                'Média geral',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: cs.onSurface.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                mediaClamp.toStringAsFixed(1),
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: cs.primary,
                ),
              ),
              Text(
                'de 5',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Notas por fruto',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        GraficoBarrasResultados(valores: valores),
      ],
    );
  }
}
