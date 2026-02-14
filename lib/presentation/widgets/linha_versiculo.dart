import 'package:flutter/material.dart';

import '../../core/constants.dart';

/// Exibe o versículo em português (exortação ou fortalecimento conforme a nota).
class LinhaVersiculo extends StatelessWidget {
  const LinhaVersiculo({
    super.key,
    required this.indice,
    required this.nota,
  });

  final int indice;
  final int nota;

  String get _referencia {
    final isExortacao = nota < FrutosConstants.limiarNotaAlta;
    final key = isExortacao ? 'exortacao' : 'fortalecimento';
    return FrutosConstants.referenciasPorFruto[indice][key]!;
  }

  String get _textoPt {
    final isExortacao = nota < FrutosConstants.limiarNotaAlta;
    final key = isExortacao ? 'exortacao' : 'fortalecimento';
    return FrutosConstants.versiculosTextoPt[indice][key]!;
  }

  String get _label {
    final isExortacao = nota < FrutosConstants.limiarNotaAlta;
    return isExortacao ? 'Exortação' : 'Fortalecimento';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isExortacao = nota < FrutosConstants.limiarNotaAlta;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          _label,
          style: TextStyle(
            color: isExortacao
                ? Colors.amber.shade700
                : Colors.green.shade700,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _textoPt,
          style: TextStyle(
            color: cs.onSurface,
            fontSize: 15,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '— $_referencia',
          style: TextStyle(
            color: cs.primary,
            fontSize: 13,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
