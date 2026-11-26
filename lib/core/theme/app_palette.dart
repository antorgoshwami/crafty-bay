import 'package:flutter/material.dart';

/// Available dynamic color palettes that users can switch at runtime.
enum AppPalette {
  coral(
    label: 'Obsidian & Coral',
    subtitle: 'High-contrast modern commerce',
    previewPrimary: Color(0xFFFF5A36),
    previewAccent: Color(0xFFFFB020),
    previewHero: Color(0xFF16181F),
  ),
  indigo(
    label: 'Electric Indigo & Mint',
    subtitle: 'Crisp tech-store aesthetic',
    previewPrimary: Color(0xFF4F46E5),
    previewAccent: Color(0xFF10B981),
    previewHero: Color(0xFF1E1B4B),
  ),
  emerald(
    label: 'Emerald Luxe & Gold',
    subtitle: 'Refined forest & warm gold',
    previewPrimary: Color(0xFF0F766E),
    previewAccent: Color(0xFFD97706),
    previewHero: Color(0xFF0B2E2B),
  ),
  plum(
    label: 'Velvet Violet & Rose',
    subtitle: 'Expressive boutique palette',
    previewPrimary: Color(0xFF7C3AED),
    previewAccent: Color(0xFFEC4899),
    previewHero: Color(0xFF2E1065),
  );

  const AppPalette({
    required this.label,
    required this.subtitle,
    required this.previewPrimary,
    required this.previewAccent,
    required this.previewHero,
  });

  final String label;
  final String subtitle;
  final Color previewPrimary;
  final Color previewAccent;
  final Color previewHero;

  static AppPalette fromName(String? name) {
    for (final p in AppPalette.values) {
      if (p.name == name) return p;
    }
    return AppPalette.coral;
  }
}

/// Semantic color tokens exposed via `Theme.of(context).extension<AppThemeColors>()`.
///
/// Supports animated transitions between Light/Dark mode and all [AppPalette]s.
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.primary,
    required this.primaryDark,
    required this.primarySoft,
    required this.accent,
    required this.heroFrom,
    required this.heroVia,
    required this.heroTo,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.cardBackground,
    required this.navBackground,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.textOnPrimary,
    required this.border,
    required this.divider,
    required this.icon,
    required this.iconInactive,
    required this.error,
    required this.success,
    required this.shadow,
  });

  final Color primary;
  final Color primaryDark;
  final Color primarySoft;
  final Color accent;
  final Color heroFrom;
  final Color heroVia;
  final Color heroTo;
  final Color background;
  final Color surface;
  final Color surfaceAlt;
  final Color cardBackground;
  final Color navBackground;
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;
  final Color textOnPrimary;
  final Color border;
  final Color divider;
  final Color icon;
  final Color iconInactive;
  final Color error;
  final Color success;
  final Color shadow;

  static AppThemeColors forPalette(AppPalette palette, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return switch ((palette, isDark)) {
      (AppPalette.coral, false) => const AppThemeColors(
        primary: Color(0xFFFF5A36),
        primaryDark: Color(0xFFE04522),
        primarySoft: Color(0x1FFF5A36),
        accent: Color(0xFFFFB020),
        heroFrom: Color(0xFF16181F),
        heroVia: Color(0xFF2A1D24),
        heroTo: Color(0xFFFF5A36),
        background: Color(0xFFF7F7F9),
        surface: Color(0xFFFFFFFF),
        surfaceAlt: Color(0xFFEFEFF3),
        cardBackground: Color(0xFFFFFFFF),
        navBackground: Color(0xF5FFFFFF),
        textPrimary: Color(0xFF141519),
        textSecondary: Color(0xFF6E717C),
        textHint: Color(0xFF9EA2AE),
        textOnPrimary: Color(0xFFFFFFFF),
        border: Color(0xFFE6E7EC),
        divider: Color(0xFFECEEF2),
        icon: Color(0xFF3E424E),
        iconInactive: Color(0xFF8C909C),
        error: Color(0xFFE53935),
        success: Color(0xFF16A34A),
        shadow: Color(0x14000000),
      ),
      (AppPalette.coral, true) => const AppThemeColors(
        primary: Color(0xFFFF6B4A),
        primaryDark: Color(0xFFE85232),
        primarySoft: Color(0x2EFF6B4A),
        accent: Color(0xFFFFC247),
        heroFrom: Color(0xFF1B1D26),
        heroVia: Color(0xFF381D21),
        heroTo: Color(0xFFE85232),
        background: Color(0xFF0E1015),
        surface: Color(0xFF171A21),
        surfaceAlt: Color(0xFF21252F),
        cardBackground: Color(0xFF171A21),
        navBackground: Color(0xF5171A21),
        textPrimary: Color(0xFFF4F5F8),
        textSecondary: Color(0xFF9499A8),
        textHint: Color(0xFF6C7180),
        textOnPrimary: Color(0xFFFFFFFF),
        border: Color(0xFF272B36),
        divider: Color(0xFF232732),
        icon: Color(0xFFD2D6E2),
        iconInactive: Color(0xFF7D8394),
        error: Color(0xFFEF5350),
        success: Color(0xFF4ADE80),
        shadow: Color(0x40000000),
      ),
      (AppPalette.indigo, false) => const AppThemeColors(
        primary: Color(0xFF4F46E5),
        primaryDark: Color(0xFF4338CA),
        primarySoft: Color(0x1F4F46E5),
        accent: Color(0xFF10B981),
        heroFrom: Color(0xFF1E1B4B),
        heroVia: Color(0xFF3730A3),
        heroTo: Color(0xFF0EA5E9),
        background: Color(0xFFF5F7FC),
        surface: Color(0xFFFFFFFF),
        surfaceAlt: Color(0xFFEAEFF9),
        cardBackground: Color(0xFFFFFFFF),
        navBackground: Color(0xF5FFFFFF),
        textPrimary: Color(0xFF0F172A),
        textSecondary: Color(0xFF64748B),
        textHint: Color(0xFF94A3B8),
        textOnPrimary: Color(0xFFFFFFFF),
        border: Color(0xFFE2E8F0),
        divider: Color(0xFFEDF2F7),
        icon: Color(0xFF334155),
        iconInactive: Color(0xFF94A3B8),
        error: Color(0xFFE53935),
        success: Color(0xFF10B981),
        shadow: Color(0x140F172A),
      ),
      (AppPalette.indigo, true) => const AppThemeColors(
        primary: Color(0xFF818CF8),
        primaryDark: Color(0xFF6366F1),
        primarySoft: Color(0x2E818CF8),
        accent: Color(0xFF34D399),
        heroFrom: Color(0xFF17153B),
        heroVia: Color(0xFF312E81),
        heroTo: Color(0xFF0284C7),
        background: Color(0xFF0B0E17),
        surface: Color(0xFF131826),
        surfaceAlt: Color(0xFF1D2438),
        cardBackground: Color(0xFF131826),
        navBackground: Color(0xF5131826),
        textPrimary: Color(0xFFF1F5F9),
        textSecondary: Color(0xFF94A3B8),
        textHint: Color(0xFF64748B),
        textOnPrimary: Color(0xFFFFFFFF),
        border: Color(0xFF232C43),
        divider: Color(0xFF1E263B),
        icon: Color(0xFFCBD5E1),
        iconInactive: Color(0xFF7B8BA5),
        error: Color(0xFFEF5350),
        success: Color(0xFF34D399),
        shadow: Color(0x44000000),
      ),
      (AppPalette.emerald, false) => const AppThemeColors(
        primary: Color(0xFF0F766E),
        primaryDark: Color(0xFF115E59),
        primarySoft: Color(0x1F0F766E),
        accent: Color(0xFFD97706),
        heroFrom: Color(0xFF0B2E2B),
        heroVia: Color(0xFF115E59),
        heroTo: Color(0xFF0D9488),
        background: Color(0xFFF7F6F2),
        surface: Color(0xFFFFFFFF),
        surfaceAlt: Color(0xFFECEAE3),
        cardBackground: Color(0xFFFFFFFF),
        navBackground: Color(0xF5FFFFFF),
        textPrimary: Color(0xFF1C1917),
        textSecondary: Color(0xFF78716C),
        textHint: Color(0xFFA8A29E),
        textOnPrimary: Color(0xFFFFFFFF),
        border: Color(0xFFE7E4DC),
        divider: Color(0xFFEEECE5),
        icon: Color(0xFF44403C),
        iconInactive: Color(0xFF96908A),
        error: Color(0xFFDC2626),
        success: Color(0xFF15803D),
        shadow: Color(0x141C1917),
      ),
      (AppPalette.emerald, true) => const AppThemeColors(
        primary: Color(0xFF2DD4BF),
        primaryDark: Color(0xFF14B8A6),
        primarySoft: Color(0x292DD4BF),
        accent: Color(0xFFF59E0B),
        heroFrom: Color(0xFF072220),
        heroVia: Color(0xFF115E59),
        heroTo: Color(0xFF14B8A6),
        background: Color(0xFF0B1110),
        surface: Color(0xFF131D1B),
        surfaceAlt: Color(0xFF1C2A28),
        cardBackground: Color(0xFF131D1B),
        navBackground: Color(0xF5131D1B),
        textPrimary: Color(0xFFF5F5F4),
        textSecondary: Color(0xFF9CA8A5),
        textHint: Color(0xFF6B7875),
        textOnPrimary: Color(0xFF072220),
        border: Color(0xFF223330),
        divider: Color(0xFF1D2C29),
        icon: Color(0xFFD6DFDD),
        iconInactive: Color(0xFF7A8B87),
        error: Color(0xFFF87171),
        success: Color(0xFF4ADE80),
        shadow: Color(0x44000000),
      ),
      (AppPalette.plum, false) => const AppThemeColors(
        primary: Color(0xFF7C3AED),
        primaryDark: Color(0xFF6D28D9),
        primarySoft: Color(0x1F7C3AED),
        accent: Color(0xFFEC4899),
        heroFrom: Color(0xFF2E1065),
        heroVia: Color(0xFF6D28D9),
        heroTo: Color(0xFFEC4899),
        background: Color(0xFFF8F6FB),
        surface: Color(0xFFFFFFFF),
        surfaceAlt: Color(0xFFEFEBF6),
        cardBackground: Color(0xFFFFFFFF),
        navBackground: Color(0xF5FFFFFF),
        textPrimary: Color(0xFF1A1328),
        textSecondary: Color(0xFF6E6680),
        textHint: Color(0xFFA29BB2),
        textOnPrimary: Color(0xFFFFFFFF),
        border: Color(0xFFE8E3F0),
        divider: Color(0xFFF0ECF7),
        icon: Color(0xFF443B59),
        iconInactive: Color(0xFF968EA8),
        error: Color(0xFFE11D48),
        success: Color(0xFF16A34A),
        shadow: Color(0x141A1328),
      ),
      (AppPalette.plum, true) => const AppThemeColors(
        primary: Color(0xFFA78BFA),
        primaryDark: Color(0xFF8B5CF6),
        primarySoft: Color(0x2EA78BFA),
        accent: Color(0xFFF472B6),
        heroFrom: Color(0xFF230C4D),
        heroVia: Color(0xFF5B21B6),
        heroTo: Color(0xFFDB2777),
        background: Color(0xFF0F0B17),
        surface: Color(0xFF191326),
        surfaceAlt: Color(0xFF241C36),
        cardBackground: Color(0xFF191326),
        navBackground: Color(0xF5191326),
        textPrimary: Color(0xFFF6F3FC),
        textSecondary: Color(0xFFA49BB8),
        textHint: Color(0xFF746B88),
        textOnPrimary: Color(0xFF150E24),
        border: Color(0xFF2D2442),
        divider: Color(0xFF261E39),
        icon: Color(0xFFDCD6EB),
        iconInactive: Color(0xFF857B9B),
        error: Color(0xFFFB7185),
        success: Color(0xFF4ADE80),
        shadow: Color(0x44000000),
      ),
    };
  }

  @override
  AppThemeColors copyWith({
    Color? primary,
    Color? primaryDark,
    Color? primarySoft,
    Color? accent,
    Color? heroFrom,
    Color? heroVia,
    Color? heroTo,
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? cardBackground,
    Color? navBackground,
    Color? textPrimary,
    Color? textSecondary,
    Color? textHint,
    Color? textOnPrimary,
    Color? border,
    Color? divider,
    Color? icon,
    Color? iconInactive,
    Color? error,
    Color? success,
    Color? shadow,
  }) {
    return AppThemeColors(
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primarySoft: primarySoft ?? this.primarySoft,
      accent: accent ?? this.accent,
      heroFrom: heroFrom ?? this.heroFrom,
      heroVia: heroVia ?? this.heroVia,
      heroTo: heroTo ?? this.heroTo,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      cardBackground: cardBackground ?? this.cardBackground,
      navBackground: navBackground ?? this.navBackground,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textHint: textHint ?? this.textHint,
      textOnPrimary: textOnPrimary ?? this.textOnPrimary,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      icon: icon ?? this.icon,
      iconInactive: iconInactive ?? this.iconInactive,
      error: error ?? this.error,
      success: success ?? this.success,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      heroFrom: Color.lerp(heroFrom, other.heroFrom, t)!,
      heroVia: Color.lerp(heroVia, other.heroVia, t)!,
      heroTo: Color.lerp(heroTo, other.heroTo, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      navBackground: Color.lerp(navBackground, other.navBackground, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      textOnPrimary: Color.lerp(textOnPrimary, other.textOnPrimary, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      icon: Color.lerp(icon, other.icon, t)!,
      iconInactive: Color.lerp(iconInactive, other.iconInactive, t)!,
      error: Color.lerp(error, other.error, t)!,
      success: Color.lerp(success, other.success, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}

/// Shorthand for reading dynamic [AppThemeColors] from any widget's [BuildContext].
extension AppThemeContext on BuildContext {
  AppThemeColors get colors =>
      Theme.of(this).extension<AppThemeColors>() ??
      AppThemeColors.forPalette(AppPalette.coral, Theme.of(this).brightness);
}
