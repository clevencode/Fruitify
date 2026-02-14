import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../presentation/screens/main_shell_screen.dart';

class FrutosDoEspiritoApp extends StatefulWidget {
  const FrutosDoEspiritoApp({super.key});

  @override
  State<FrutosDoEspiritoApp> createState() => _FrutosDoEspiritoAppState();
}

class _FrutosDoEspiritoAppState extends State<FrutosDoEspiritoApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: MainShellScreen(
        themeMode: _themeMode,
        onThemeModeChanged: _setThemeMode,
      ),
    );
  }
}
