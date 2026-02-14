import 'package:flutter/material.dart';

import '../../core/constants.dart';
import 'frutos_screen.dart';
import 'resultados_screen.dart';
import 'menu_screen.dart';

/// Shell com navegação inferior: Frutos, Resultados, Menu.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;
  final List<int> _valores = List.generate(
    FrutosConstants.frutos.length,
    (_) => FrutosConstants.notaMinima,
  );

  void _onNotaSaved(int index, int value) {
    setState(() {
      if (index >= 0 && index < _valores.length) {
        _valores[index] = value.clamp(
          FrutosConstants.notaMinima,
          FrutosConstants.notaMaxima,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          FrutosScreen(
            valores: _valores,
            onNotaSaved: _onNotaSaved,
          ),
          ResultadosScreen(valores: _valores),
          MenuScreen(
            themeMode: widget.themeMode,
            onThemeModeChanged: widget.onThemeModeChanged,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            selectedIcon: Icon(Icons.spa_rounded),
            label: 'Frutos',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Resultados',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_rounded),
            selectedIcon: Icon(Icons.tune_rounded),
            label: 'Menu',
          ),
        ],
      ),
    );
  }
}
