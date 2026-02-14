import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

/// Container com estilo glassmorphism (blur + semi-transparente).
class MorphismBox extends StatelessWidget {
  const MorphismBox({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.clipBehavior = Clip.antiAlias,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = borderRadius ?? 24.0;
    final decoration = isDark
        ? AppTheme.morphismDecorationDark(context)
        : AppTheme.morphismDecorationLight(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      clipBehavior: clipBehavior,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: padding ?? const EdgeInsets.all(20),
          decoration: decoration,
          child: child,
        ),
      ),
    );
  }
}
