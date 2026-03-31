import 'package:flutter/material.dart';

/// Tema principal do aplicativo Abely.
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        primary: AppColors.primary,
        surface: AppColors.surfaceLight,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.backgroundWhite,
      textTheme: _lightTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontFamily: 'Poppins',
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
            fontFamily: 'Poppins',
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
            fontFamily: 'Poppins',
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
      fontFamily: 'Poppins',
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
          fontFamily: 'Poppins',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.backgroundDark, // ícones com cor do fundo escuro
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
            fontFamily: 'Poppins',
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
            fontFamily: 'Poppins',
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
    // Heading 1: 32px, Semibold - títulos principais
    displayLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 32,
      fontWeight: FontWeight.w600,
      height: 1.25,
    ),
    // Heading 2: 24px, Semibold - subtítulos de páginas
    displayMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 24,
      fontWeight: FontWeight.w600,
      height: 1.33,
    ),
    // Heading 3: 20px, Semibold - títulos de seções
    displaySmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    // Heading 4: 18px, Semibold - nomes em cards
    headlineLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.33,
    ),
    // Body 1: 16px, Medium - títulos de seções menores
    headlineMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
    // Body 2: 14px, Regular - textos secundários
    headlineSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.43,
    ),
    // Label 1: 16px, Medium - labels importantes
    titleLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
    // Label 2: 14px, Medium - labels de formulários
    titleMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.43,
    ),
    // Body 3: 12px, Regular - textos pequenos
    titleSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.33,
    ),
    // Body 1: 16px, Medium - textos principais
    bodyLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
    // Body 2: 14px, Regular - descrições
    bodyMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.43,
    ),
    // Body 3: 12px, Regular - legendas
    bodySmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.33,
    ),
    // Label Mono 1: 16px, Semibold - badges grandes
    labelLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.5,
    ),
    // Label Mono 2: 14px, Semibold - badges médios
    labelMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.43,
    ),
    // Label Mono 3: 12px, Semibold - badges pequenos
    labelSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 1.33,
    ),
  );

  static const TextTheme _darkTextTheme = TextTheme(
    // Heading 1: 32px, Semibold - títulos principais
    displayLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 32,
      fontWeight: FontWeight.w600,
      height: 1.25,
    ),
    // Heading 2: 24px, Semibold - subtítulos de páginas
    displayMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 24,
      fontWeight: FontWeight.w600,
      height: 1.33,
    ),
    // Heading 3: 20px, Semibold - títulos de seções
    displaySmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    // Heading 4: 18px, Semibold - nomes em cards
    headlineLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.33,
    ),
    // Body 1: 16px, Medium - títulos de seções menores
    headlineMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
    // Body 2: 14px, Regular - textos secundários
    headlineSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.43,
    ),
    // Label 1: 16px, Medium - labels importantes
    titleLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
    // Label 2: 14px, Medium - labels de formulários
    titleMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.43,
    ),
    // Body 3: 12px, Regular - textos pequenos
    titleSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.33,
    ),
    // Body 1: 16px, Medium - textos principais
    bodyLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
    // Body 2: 14px, Regular - descrições
    bodyMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.43,
    ),
    // Body 3: 12px, Regular - legendas
    bodySmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.33,
    ),
    // Label Mono 1: 16px, Semibold - badges grandes
    labelLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.5,
    ),
    // Label Mono 2: 14px, Semibold - badges médios
    labelMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.43,
    ),
    // Label Mono 3: 12px, Semibold - badges pequenos
    labelSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 1.33,
    ),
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
  // ========== PRIMARY (Verde Água) ==========
  static const Color primary50 = Color(0xFFE6FAF7);
  static const Color primary100 = Color(0xFFB3F1E8);
  static const Color primary200 = Color(0xFF80E8D9);
  static const Color primary300 = Color(0xFF4DDFCA);
  static const Color primary400 = Color(0xFF1DD3B0);
  static const Color primary = Color(0xFF1DD3B0); // 500 - MAIN
  static const Color primary600 = Color(0xFF17A98D);
  static const Color primary700 = Color(0xFF127F6A);
  static const Color primary800 = Color(0xFF0C5547);
  static const Color primary900 = Color(0xFF062B23);

  // ========== SECONDARY (Azul) ==========
  static const Color secondary50 = Color(0xFFE6F0F2);
  static const Color secondary100 = Color(0xFFB3D4DB);
  static const Color secondary200 = Color(0xFF80B8C4);
  static const Color secondary300 = Color(0xFF4D9CAD);
  static const Color secondary400 = Color(0xFF1A8096);
  static const Color secondary = Color(0xFF086375); // 500 - MAIN
  static const Color secondary600 = Color(0xFF064F5E);
  static const Color secondary700 = Color(0xFF053B46);
  static const Color secondary800 = Color(0xFF03272F);
  static const Color secondary900 = Color(0xFF021317);

  // ========== ERROR (Vermelho) ==========
  static const Color error50 = Color(0xFFFDE6E7);
  static const Color error100 = Color(0xFFF9B3B4);
  static const Color error200 = Color(0xFFF58082);
  static const Color error300 = Color(0xFFF14D4F);
  static const Color error400 = Color(0xFFED0C0F);
  static const Color error = Color(0xFFED0C0F); // 500 - MAIN
  static const Color error600 = Color(0xFFBE0A0C);
  static const Color error700 = Color(0xFF8E0709);
  static const Color error800 = Color(0xFF5F0506);
  static const Color error900 = Color(0xFF2F0203);

  // ========== WARNING (Amarelo) ==========
  static const Color warning50 = Color(0xFFFFF5E6);
  static const Color warning100 = Color(0xFFFEE3B3);
  static const Color warning200 = Color(0xFFFED180);
  static const Color warning300 = Color(0xFFFDBF4D);
  static const Color warning400 = Color(0xFFFDB022);
  static const Color warning = Color(0xFFFDB022); // 500 - MAIN
  static const Color warning600 = Color(0xFFCA8D1B);
  static const Color warning700 = Color(0xFF986A14);
  static const Color warning800 = Color(0xFF65470E);
  static const Color warning900 = Color(0xFF332307);

  // ========== SUCCESS (Verde) ==========
  static const Color success50 = Color(0xFFE9F9F1);
  static const Color success100 = Color(0xFFBFEFD6);
  static const Color success200 = Color(0xFF95E5BB);
  static const Color success300 = Color(0xFF6BDBA0);
  static const Color success400 = Color(0xFF32D583);
  static const Color success = Color(0xFF32D583); // 500 - MAIN
  static const Color success600 = Color(0xFF28AA69);
  static const Color success700 = Color(0xFF1E804F);
  static const Color success800 = Color(0xFF145535);
  static const Color success900 = Color(0xFF0A2B1A);

  // ========== NEUTRAL/TEXT ==========
  static const Color neutralWhite = Color(0xFFFFFFFF);
  static const Color neutralLoud = Color(0xFF0D0D0D); // texto principal
  static const Color neutralNormal = Color(0xFF4A4A4A); // texto secundário
  static const Color neutralMuted = Color(0xFF717171); // texto terciário
  static const Color neutralSubdued = Color(0xFFA0A0A0); // texto desabilitado
  static const Color neutralDisabled = Color(
    0xFFD4D4D4,
  ); // texto muito desabilitado

  // ========== BACKGROUND ==========
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color backgroundNormal = Color(0xFFEEF7F5); // fundo padrão claro (#EEF7F5)
  static const Color backgroundSoft = Color(0xFFFAFAFA); // fundo suave

  // ========== BORDER ==========
  static const Color borderLine = Color(0xFFE0E0E0); // borda padrão
  static const Color borderDisabled = Color(0xFFF0F0F0); // borda desabilitada

  // ========== ALIASES PARA COMPATIBILIDADE ==========
  // Tema Claro
  static const Color surfaceLight = backgroundWhite;
  static const Color backgroundLight = backgroundWhite;

  // Tema Escuro (especificações customizadas)
  static const Color backgroundDark = Color(
    0xFF090C17,
  ); // fundo escuro customizado
  static const Color surfaceDark = Color(
    0xFF1A1D2E,
  ); // tom mais claro do fundo para cards/inputs

  // Texto
  static const Color textOnPrimary = neutralWhite;
}

/// Extensão para acessar ColorScheme via Get.theme.colors
extension ThemeColors on ThemeData {
  ColorScheme get colors => colorScheme;
}

/// Extensão para acessar cores semânticas adaptadas ao tema
extension SemanticColors on ThemeData {
  /// Retorna a cor info apropriada para o tema atual (usa Secondary)
  Color get info => brightness == Brightness.dark
      ? AppColors.secondary400
      : AppColors.secondary;

  /// Retorna a cor infoLight apropriada para o tema atual
  Color get infoLight => brightness == Brightness.dark
      ? AppColors.secondary300
      : AppColors.secondary400;

  /// Retorna a cor success apropriada para o tema atual
  Color get success =>
      brightness == Brightness.dark ? AppColors.success400 : AppColors.success;

  /// Retorna a cor error apropriada para o tema atual
  Color get error =>
      brightness == Brightness.dark ? AppColors.error400 : AppColors.error;

  /// Retorna a cor warning apropriada para o tema atual
  Color get warning =>
      brightness == Brightness.dark ? AppColors.warning400 : AppColors.warning;

  /// Retorna a cor warningDark apropriada para o tema atual
  Color get warningDark => brightness == Brightness.dark
      ? AppColors.warning600
      : AppColors.warning600;

  /// Retorna a cor highlight apropriada para o tema atual (usa Primary)
  Color get highlight =>
      brightness == Brightness.dark ? AppColors.primary400 : AppColors.primary;
}
