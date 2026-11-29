import 'package:material_ui/material_ui.dart';

class AnniversaryPalette extends ThemeExtension<AnniversaryPalette> {
  const AnniversaryPalette({
    required this.page,
    required this.ink,
    required this.muted,
    required this.soft,
    required this.hint,
    required this.card,
    required this.line,
    required this.accent,
    required this.accentPressed,
    required this.tint,
    required this.accentInk,
    required this.income,
    required this.expense,
    required this.unknown,
  });

  final Color page;
  final Color ink;
  final Color muted;
  final Color soft;
  final Color hint;
  final Color card;
  final Color line;
  final Color accent;
  final Color accentPressed;
  final Color tint;
  final Color accentInk;
  final Color income;
  final Color expense;
  final Color unknown;

  static const light = AnniversaryPalette(
    page: Color(0xFFFFF6EA),
    ink: Color(0xFF3B2A22),
    muted: Color(0xFF7A5346),
    soft: Color(0xFFA58A74),
    hint: Color(0xFFB09484),
    card: Color(0xFFFFFDF8),
    line: Color(0xFFE6CBB8),
    accent: Color(0xFFE8875A),
    accentPressed: Color(0xFFD9764A),
    tint: Color(0xFFFFF0E6),
    accentInk: Color(0xFFA4532C),
    income: Color(0xFF2FA37C),
    expense: Color(0xFF9A3B32),
    unknown: Color(0xFFE9A12F),
  );

  static const dark = AnniversaryPalette(
    page: Color(0xFF1C1410),
    ink: Color(0xFFFFF6EA),
    muted: Color(0xFFE6CBB8),
    soft: Color(0xFFB09484),
    hint: Color(0xFFA58A74),
    card: Color(0xFF2C211C),
    line: Color(0xFF4A382F),
    accent: Color(0xFFE8875A),
    accentPressed: Color(0xFFD9764A),
    tint: Color(0xFF3A2820),
    accentInk: Color(0xFFF0B08A),
    income: Color(0xFF3DBF90),
    expense: Color(0xFFE07A72),
    unknown: Color(0xFFE9A12F),
  );

  @override
  AnniversaryPalette copyWith({
    Color? page,
    Color? ink,
    Color? muted,
    Color? soft,
    Color? hint,
    Color? card,
    Color? line,
    Color? accent,
    Color? accentPressed,
    Color? tint,
    Color? accentInk,
    Color? income,
    Color? expense,
    Color? unknown,
  }) {
    return AnniversaryPalette(
      page: page ?? this.page,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      soft: soft ?? this.soft,
      hint: hint ?? this.hint,
      card: card ?? this.card,
      line: line ?? this.line,
      accent: accent ?? this.accent,
      accentPressed: accentPressed ?? this.accentPressed,
      tint: tint ?? this.tint,
      accentInk: accentInk ?? this.accentInk,
      income: income ?? this.income,
      expense: expense ?? this.expense,
      unknown: unknown ?? this.unknown,
    );
  }

  @override
  AnniversaryPalette lerp(ThemeExtension<AnniversaryPalette>? other, double t) {
    if (other is! AnniversaryPalette) {
      return this;
    }
    return AnniversaryPalette(
      page: Color.lerp(page, other.page, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      soft: Color.lerp(soft, other.soft, t)!,
      hint: Color.lerp(hint, other.hint, t)!,
      card: Color.lerp(card, other.card, t)!,
      line: Color.lerp(line, other.line, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentPressed: Color.lerp(accentPressed, other.accentPressed, t)!,
      tint: Color.lerp(tint, other.tint, t)!,
      accentInk: Color.lerp(accentInk, other.accentInk, t)!,
      income: Color.lerp(income, other.income, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      unknown: Color.lerp(unknown, other.unknown, t)!,
    );
  }
}

ThemeMode themeModeFromName(String? name) {
  return switch (name) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}

AnniversaryPalette paletteOf(BuildContext context) {
  return Theme.of(context).extension<AnniversaryPalette>() ??
      AnniversaryPalette.light;
}

ThemeData anniversaryTheme() => _anniversaryTheme(AnniversaryPalette.light);

ThemeData anniversaryDarkTheme() => _anniversaryTheme(AnniversaryPalette.dark);

ThemeData _anniversaryTheme(AnniversaryPalette colors) {
  final dark = colors == AnniversaryPalette.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: colors.accent,
    brightness: dark ? Brightness.dark : Brightness.light,
  ).copyWith(
    primary: colors.accent,
    onPrimary: const Color(0xFFFFFFFF),
    primaryContainer: colors.tint,
    onPrimaryContainer: colors.accentInk,
    secondary: colors.income,
    onSecondary: const Color(0xFFFFFFFF),
    surface: colors.card,
    onSurface: colors.ink,
    onSurfaceVariant: colors.muted,
    outline: colors.line,
    outlineVariant: colors.line,
    error: colors.expense,
    onError: const Color(0xFFFFFFFF),
  );
  final shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  );
  final outline = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: colors.line),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: dark ? Brightness.dark : Brightness.light,
    colorScheme: scheme,
    scaffoldBackgroundColor: colors.page,
    splashColor: colors.accent.withValues(alpha: 0.12),
    appBarTheme: AppBarTheme(
      backgroundColor: colors.page,
      foregroundColor: colors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: colors.ink,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color: colors.ink,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      titleMedium: TextStyle(color: colors.ink, fontWeight: FontWeight.w700),
      titleSmall: TextStyle(color: colors.ink, fontWeight: FontWeight.w700),
      bodyLarge: TextStyle(color: colors.ink),
      bodyMedium: TextStyle(color: colors.ink),
      bodySmall: TextStyle(color: colors.muted),
      labelLarge: TextStyle(color: colors.muted, fontWeight: FontWeight.w600),
      labelMedium: TextStyle(color: colors.muted),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colors.accent,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
        shape: shape,
        minimumSize: const Size(0, 44),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.accentInk,
        side: BorderSide(color: colors.line),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colors.accentInk,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colors.accent,
      foregroundColor: Colors.white,
      extendedTextStyle: const TextStyle(fontWeight: FontWeight.w700),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.card,
      hintStyle: TextStyle(color: colors.hint),
      labelStyle: TextStyle(color: colors.muted),
      border: outline,
      enabledBorder: outline,
      focusedBorder: outline.copyWith(
        borderSide: BorderSide(color: colors.accent, width: 2),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return colors.soft;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return colors.accent;
        }
        return colors.line;
      }),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.accent;
          }
          return colors.card;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return colors.muted;
        }),
        side: WidgetStatePropertyAll(BorderSide(color: colors.line)),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.accent),
    dividerColor: colors.line,
    extensions: [colors],
  );
}
