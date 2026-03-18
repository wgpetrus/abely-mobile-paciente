import 'package:flutter/material.dart';

/// Tema principal do aplicativo Abely.
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Figtree',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        primary: AppColors.primary,
        surface: AppColors.surfaceLight,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.backgroundLight,
      textTheme: _lightTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontFamily: 'Figtree',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        filled: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          textStyle: const TextStyle(
            fontFamily: 'Figtree',
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          textStyle: const TextStyle(
            fontFamily: 'Figtree',
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Figtree',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        primary: AppColors.primary,
        surface: AppColors.surfaceDark,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.backgroundDark,
      textTheme: _darkTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontFamily: 'Figtree',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        color: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        filled: true,
        fillColor: AppColors.surfaceDark,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          textStyle: const TextStyle(
            fontFamily: 'Figtree',
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          textStyle: const TextStyle(
            fontFamily: 'Figtree',
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
    );
  }

  static const TextTheme _lightTextTheme = TextTheme(
    displayLarge: TextStyle(fontFamily: 'Figtree', fontSize: 57, fontWeight: FontWeight.w400),
    displayMedium: TextStyle(fontFamily: 'Figtree', fontSize: 45, fontWeight: FontWeight.w400),
    displaySmall: TextStyle(fontFamily: 'Figtree', fontSize: 36, fontWeight: FontWeight.w400),
    headlineLarge: TextStyle(fontFamily: 'Figtree', fontSize: 32, fontWeight: FontWeight.w400),
    headlineMedium: TextStyle(fontFamily: 'Figtree', fontSize: 28, fontWeight: FontWeight.w400),
    headlineSmall: TextStyle(fontFamily: 'Figtree', fontSize: 24, fontWeight: FontWeight.w400),
    titleLarge: TextStyle(fontFamily: 'Figtree', fontSize: 22, fontWeight: FontWeight.w500),
    titleMedium: TextStyle(fontFamily: 'Figtree', fontSize: 16, fontWeight: FontWeight.w500),
    titleSmall: TextStyle(fontFamily: 'Figtree', fontSize: 14, fontWeight: FontWeight.w500),
    bodyLarge: TextStyle(fontFamily: 'Figtree', fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontFamily: 'Figtree', fontSize: 14, fontWeight: FontWeight.w400),
    bodySmall: TextStyle(fontFamily: 'Figtree', fontSize: 12, fontWeight: FontWeight.w400),
    labelLarge: TextStyle(fontFamily: 'Figtree', fontSize: 14, fontWeight: FontWeight.w500),
    labelMedium: TextStyle(fontFamily: 'Figtree', fontSize: 12, fontWeight: FontWeight.w500),
    labelSmall: TextStyle(fontFamily: 'Figtree', fontSize: 11, fontWeight: FontWeight.w500),
  );

  static const TextTheme _darkTextTheme = TextTheme(
    displayLarge: TextStyle(fontFamily: 'Figtree', fontSize: 57, fontWeight: FontWeight.w400),
    displayMedium: TextStyle(fontFamily: 'Figtree', fontSize: 45, fontWeight: FontWeight.w400),
    displaySmall: TextStyle(fontFamily: 'Figtree', fontSize: 36, fontWeight: FontWeight.w400),
    headlineLarge: TextStyle(fontFamily: 'Figtree', fontSize: 32, fontWeight: FontWeight.w400),
    headlineMedium: TextStyle(fontFamily: 'Figtree', fontSize: 28, fontWeight: FontWeight.w400),
    headlineSmall: TextStyle(fontFamily: 'Figtree', fontSize: 24, fontWeight: FontWeight.w400),
    titleLarge: TextStyle(fontFamily: 'Figtree', fontSize: 22, fontWeight: FontWeight.w500),
    titleMedium: TextStyle(fontFamily: 'Figtree', fontSize: 16, fontWeight: FontWeight.w500),
    titleSmall: TextStyle(fontFamily: 'Figtree', fontSize: 14, fontWeight: FontWeight.w500),
    bodyLarge: TextStyle(fontFamily: 'Figtree', fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontFamily: 'Figtree', fontSize: 14, fontWeight: FontWeight.w400),
    bodySmall: TextStyle(fontFamily: 'Figtree', fontSize: 12, fontWeight: FontWeight.w400),
    labelLarge: TextStyle(fontFamily: 'Figtree', fontSize: 14, fontWeight: FontWeight.w500),
    labelMedium: TextStyle(fontFamily: 'Figtree', fontSize: 12, fontWeight: FontWeight.w500),
    labelSmall: TextStyle(fontFamily: 'Figtree', fontSize: 11, fontWeight: FontWeight.w500),
  );
}

/// Espaçamentos padronizados (escala 12/6/3).
class AppSpacing {
  static const double xs = 3.0;
  static const double sm = 6.0;
  static const double md = 12.0;
  static const double lg = 24.0;
  static const double xl = 36.0;
  static const double xxl = 48.0;
}

/// Border radius padronizados.
class AppRadius {
  static const double small = 4.0;
  static const double medium = 8.0;
  static const double large = 16.0;
  static const double circular = 999.0;
}

/// Paleta de cores do Figma.
class AppColors {
  // Cores de Marca
  static const Color primary = Color(0xFFE73887);
  static const Color primaryVariant1 = Color(0xFFB01686);
  static const Color primaryVariant2 = Color(0xFF6E1F78);

  // Cores de Superfície - Tema Claro
  static const Color surfaceLight = Color(0xFFF6F7F9);
  static const Color surfaceLight2 = Color(0xFFE6EAED);
  static const Color surfaceLight3 = Color(0xFFD4D8E1);
  static const Color backgroundLight = surfaceLight;

  // Cores de Superfície - Tema Escuro
  static const Color backgroundDark = Color(0xFF191B34);
  static const Color surfaceDark = Color(0xFF31324E);

  // Cores Complementares - Tema Claro (originais perfeitas)
  static const Color info = Color(0xFF0965E0);
  static const Color infoLight = Color(0xFF019EE3);
  static const Color success = Color(0xFF00B07F);
  static const Color error = Color(0xFFD8113C);
  static const Color warning = Color(0xFFB8BE12);
  static const Color warningDark = Color(0xFFFE901D);
  static const Color highlight = Color(0xFFAB0AE4);

  // Cores Complementares - Variações para Tema Escuro (melhor contraste)
  static const Color infoDark = Color(0xFF4A9FFF);
  static const Color infoLightDark = Color(0xFF3DB8F5);
  static const Color successDark = Color(0xFF2DD4A8);
  static const Color errorDark = Color(0xFFFF5C7C);
  static const Color warningDarkMode = Color(0xFFD4DB3A);
  static const Color warningDarkDark = Color(0xFFFFAA4D);
  static const Color highlightDark = Color(0xFFC855F0);

  // Cores de Texto (usar Get.theme.colorScheme ao invés dessas)
  static const Color textOnPrimary = Color(0xFFFFFFFF);
}

/// Extensão para acessar ColorScheme via Get.theme.colors
extension ThemeColors on ThemeData {
  ColorScheme get colors => colorScheme;
}

/// Extensão para acessar cores semânticas adaptadas ao tema
extension SemanticColors on ThemeData {
  /// Retorna a cor info apropriada para o tema atual
  Color get info => brightness == Brightness.dark ? AppColors.infoDark : AppColors.info;
  
  /// Retorna a cor infoLight apropriada para o tema atual
  Color get infoLight => brightness == Brightness.dark ? AppColors.infoLightDark : AppColors.infoLight;
  
  /// Retorna a cor success apropriada para o tema atual
  Color get success => brightness == Brightness.dark ? AppColors.successDark : AppColors.success;
  
  /// Retorna a cor error apropriada para o tema atual
  Color get error => brightness == Brightness.dark ? AppColors.errorDark : AppColors.error;
  
  /// Retorna a cor warning apropriada para o tema atual
  Color get warning => brightness == Brightness.dark ? AppColors.warningDarkMode : AppColors.warning;
  
  /// Retorna a cor warningDark apropriada para o tema atual
  Color get warningDark => brightness == Brightness.dark ? AppColors.warningDarkDark : AppColors.warningDark;
  
  /// Retorna a cor highlight apropriada para o tema atual
  Color get highlight => brightness == Brightness.dark ? AppColors.highlightDark : AppColors.highlight;
}
