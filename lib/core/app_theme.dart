import 'package:flutter/material.dart';

/// Tema simples: branco no claro, escuro no dark.
class AppTheme {
  AppTheme._();

  // Escala de cinza para gradiente e morphism
  static const Color _gray50 = Color(0xFFFAFAFA);
  static const Color _gray100 = Color(0xFFF0F0F0);
  static const Color _gray200 = Color(0xFFE5E5E5);
  static const Color _gray400 = Color(0xFF9E9E9E);
  static const Color _gray500 = Color(0xFF757575);
  static const Color _gray600 = Color(0xFF616161);
  static const Color _gray700 = Color(0xFF424242);
  static const Color _gray800 = Color(0xFF2D2D2D);
  static const Color _gray900 = Color(0xFF1A1A1A);

  static const Color _darkBg = Color(0xFF121212);
  static const Color _darkSurface = Color(0xFF1E1E1E);
  static const Color _darkSurface2 = Color(0xFF2A2A2A);
  static const Color _onDark = Color(0xFFE8E8E8);

  /// Estilo morphism light: fundo branco, borda suave.
  static BoxDecoration morphismDecorationLight(BuildContext context) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: _gray200, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  /// Estilo morphism dark.
  static BoxDecoration morphismDecorationDark(BuildContext context) {
    return BoxDecoration(
      color: _darkSurface,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: _darkSurface2, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.2),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration morphismDecoration(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? morphismDecorationDark(context)
        : morphismDecorationLight(context);
  }

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        primary: _gray800,
        onPrimary: _gray50,
        primaryContainer: _gray200,
        onPrimaryContainer: _gray800,
        surface: Colors.white,
        onSurface: _gray800,
        surfaceContainerHighest: _gray50,
        surfaceContainerHigh: Colors.white,
        surfaceContainerLowest: Colors.white,
        outline: _gray400,
        outlineVariant: _gray200,
      ),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: _gray800,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _gray800,
          letterSpacing: -0.3,
        ),
      ),
      textTheme: _textTheme(Brightness.light),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: _gray200, width: 1),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _gray800,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _gray800,
          foregroundColor: _gray50,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: _gray200,
        elevation: 0,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontWeight: FontWeight.w600,
              color: _gray800,
              fontSize: 12,
            );
          }
          return const TextStyle(color: _gray400, fontSize: 12);
        }),
      ),
    );
  }

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        primary: _gray200,
        onPrimary: _gray900,
        primaryContainer: _gray700,
        onPrimaryContainer: _gray100,
        surface: _darkSurface,
        onSurface: _onDark,
        surfaceContainerHighest: _darkSurface2,
        surfaceContainerHigh: _darkSurface,
        surfaceContainerLowest: _darkBg,
        outline: _gray500,
        outlineVariant: _gray600,
      ),
      scaffoldBackgroundColor: _darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkBg,
        foregroundColor: _onDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xFFE8E8E8),
          letterSpacing: -0.3,
        ),
      ),
      textTheme: _textTheme(Brightness.dark),
      cardTheme: CardThemeData(
        color: _darkSurface.withValues(alpha: 0.85),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: _gray600.withValues(alpha: 0.5), width: 0.5),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: _darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _onDark,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _gray200,
          foregroundColor: _gray900,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.black.withValues(alpha: 0.5),
        indicatorColor: _gray700,
        elevation: 0,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontWeight: FontWeight.w600,
              color: _gray200,
              fontSize: 12,
            );
          }
          return const TextStyle(color: _gray500, fontSize: 12);
        }),
      ),
    );
  }

  static TextTheme _textTheme(Brightness brightness) {
    final base = Typography.englishLike2021;
    final onSurface = brightness == Brightness.light ? _gray800 : _onDark;
    return TextTheme(
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: onSurface,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w500,
        color: onSurface,
      ),
      bodyLarge: base.bodyLarge?.copyWith(height: 1.45, color: onSurface),
      bodyMedium: base.bodyMedium?.copyWith(height: 1.4, color: onSurface),
      bodySmall: base.bodySmall?.copyWith(height: 1.35, color: onSurface),
      labelLarge: base.labelLarge?.copyWith(
        fontWeight: FontWeight.w500,
        color: onSurface,
      ),
    );
  }
}
