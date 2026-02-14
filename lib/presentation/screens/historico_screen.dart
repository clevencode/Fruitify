import 'package:flutter/material.dart';

import '../../models/revisao_semanal.dart';
import '../widgets/secao_historico.dart';

/// Tela de histórico de revisões: abre ao tocar no ícone na AppBar.
class HistoricoScreen extends StatelessWidget {
  const HistoricoScreen({
    super.key,
    required this.historico,
    required this.formatarData,
    required this.onCarregar,
  });

  final List<RevisaoSemanal> historico;
  final String Function(DateTime) formatarData;
  final void Function(RevisaoSemanal) onCarregar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: SecaoHistorico(
            historico: historico,
            formatarData: formatarData,
            onCarregar: (r) {
              onCarregar(r);
              Navigator.of(context).pop();
            },
          ),
        ),
      ),
    );
  }
}
