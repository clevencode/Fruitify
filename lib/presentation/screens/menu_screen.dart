import 'package:flutter/material.dart';

import '../widgets/morphism_box.dart';

/// Menu com personalização do tema: dia, noite ou sistema.
class MenuScreen extends StatelessWidget {
  const MenuScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Menu',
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Text(
                'Aparência',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Personalização do tema: use o modo dia, noite ou siga o sistema do dispositivo.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurface.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 16),
              _ThemeTile(
                icon: Icons.wb_sunny_rounded,
                title: 'Dia',
                subtitle: 'Tema claro',
                selected: themeMode == ThemeMode.light,
                onTap: () => onThemeModeChanged(ThemeMode.light),
              ),
              _ThemeTile(
                icon: Icons.nightlight_round,
                title: 'Noite',
                subtitle: 'Tema escuro',
                selected: themeMode == ThemeMode.dark,
                onTap: () => onThemeModeChanged(ThemeMode.dark),
              ),
              _ThemeTile(
                icon: Icons.brightness_auto_rounded,
                title: 'Sistema',
                subtitle: 'Definido pelo celular',
                selected: themeMode == ThemeMode.system,
                onTap: () => onThemeModeChanged(ThemeMode.system),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeTile extends StatelessWidget {
  const _ThemeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: MorphismBox(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        borderRadius: 20,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: cs.primary, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: cs.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  Icon(Icons.done_rounded, color: cs.primary, size: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

