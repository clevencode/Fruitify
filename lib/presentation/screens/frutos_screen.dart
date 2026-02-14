import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../widgets/secao_grafico.dart';
import '../widgets/secao_intro.dart';
import '../widgets/secao_notas.dart';
import '../widgets/linha_versiculo.dart';

/// Seção principal contendo os frutos (avaliação).
class FrutosScreen extends StatefulWidget {
  const FrutosScreen({
    super.key,
    required this.valores,
    required this.onNotaSaved,
  });

  final List<int> valores;
  final void Function(int index, int value) onNotaSaved;

  @override
  State<FrutosScreen> createState() => _FrutosScreenState();
}

class _FrutosScreenState extends State<FrutosScreen> {
  int _indiceSelecionado = 0;

  void _selecionarFruto(int index) {
    setState(() => _indiceSelecionado = index);
  }

  void _mostrarDialogoVersiculo(int index) {
    if (index < 0 || index >= FrutosConstants.frutos.length) return;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: cs.surface,
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: cs.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(Icons.menu_book_rounded, color: cs.primary, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                FrutosConstants.frutos[index],
                style: theme.textTheme.titleLarge?.copyWith(
                  color: cs.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: LinhaVersiculo(indice: index, nota: widget.valores[index]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Entendi'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Frutos do Espírito',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              SecaoIntro(),
              const SizedBox(height: 28),
              SecaoGrafico(
                valores: widget.valores,
                indiceSelecionado: _indiceSelecionado,
                onFrutoTap: _selecionarFruto,
                onVersiculoTap: _mostrarDialogoVersiculo,
              ),
              const SizedBox(height: 32),
              SecaoNotas(
                valores: widget.valores,
                indiceSelecionado: _indiceSelecionado,
                onNotaSaved: widget.onNotaSaved,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
