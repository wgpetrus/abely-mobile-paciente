import 'package:flutter/material.dart';

/// Tema principal do aplicativo Abely.
///
/// Define cores, tipografia e configurações visuais seguindo Material Design 3.
class AppTheme {
  /// Cor primária do aplicativo.
  static const Color primary = Color(0xFF0A5F5F);

  /// Cor secundária do aplicativo.
  static const Color secondary = Color(0xFF0066CC);

  /// Cor de fundo do aplicativo.
  static const Color background = Color(0xFFF8FAFB);

  /// Tema claro do aplicativo.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      colorScheme: ColorScheme.light(
        primary: primary,
        onPrimary: Colors.white,
        primaryContainer: primary.withValues(alpha: 0.15),
        onPrimaryContainer: primary,
        secondary: secondary,
        onSecondary: Colors.white,
        secondaryContainer: secondary.withValues(alpha: 0.15),
        onSecondaryContainer: secondary,
        surface: background,
        onSurface: Colors.black87,
        surfaceContainerHighest: Colors.grey.shade200,
        onSurfaceVariant: Colors.grey.shade600,
        outline: Colors.grey.shade400,
        error: const Color(0xFFEF4444),
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: background,
      textTheme: _textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: primary,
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
      cardTheme: const CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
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
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: secondary,
        foregroundColor: Colors.white,
      ),
    );
  }

  /// Escala tipográfica do aplicativo.
  static const TextTheme _textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: primary,
    ),
    displayMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: primary,
    ),
    displaySmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: primary,
    ),
    headlineLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: primary,
    ),
    headlineMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: primary,
    ),
    headlineSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: primary,
    ),
    titleLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: primary,
    ),
    titleMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: primary,
    ),
    titleSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: primary,
    ),
    bodyLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: Colors.black87,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: Colors.black87,
    ),
    bodySmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.normal,
      color: Colors.black87,
    ),
    labelLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: primary,
    ),
    labelMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: primary,
    ),
    labelSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 10,
      fontWeight: FontWeight.w500,
      color: primary,
    ),
  );
}

/// Extensão para acessar cores do tema via Get.theme.colors
extension ThemeColors on ThemeData {
  ColorScheme get colors => colorScheme;
}

/// Extensão para acessar cores semânticas via Get.theme.semanticColors
extension SemanticColors on ThemeData {
  /// Cores semânticas para estados e feedback.
  AppSemanticColors get semanticColors => AppSemanticColors();
}

/// Cores semânticas do aplicativo.
///
/// Define cores para estados de sucesso, erro, aviso e informação,
/// além de cores neutras para uso geral.
class AppSemanticColors {
  /// Cor de sucesso (verde).
  final Color success = const Color(0xFF10B981);

  /// Cor de erro (vermelho).
  final Color error = const Color(0xFFEF4444);

  /// Cor de aviso (laranja).
  final Color warning = const Color(0xFFF59E0B);

  /// Cor de informação (azul).
  final Color info = const Color(0xFF3B82F6);

  // Cores neutras
  /// Branco puro.
  final Color white = Colors.white;

  /// Preto puro.
  final Color black = Colors.black;

  /// Transparente.
  final Color transparent = Colors.transparent;

  /// Cinza claro.
  final Color greyLight = Colors.grey.shade300;

  /// Cinza médio.
  final Color greyMedium = Colors.grey.shade600;

  /// Cinza escuro.
  final Color greyDark = Colors.grey.shade700;

  /// Preto com opacidade para sombras.
  Color get shadowColor => Colors.black.withValues(alpha: 0.1);

  /// Preto com opacidade para overlays.
  Color get overlayColor => Colors.black.withValues(alpha: 0.3);

  /// Âmbar para ratings.
  final Color amber = const Color(0xFFFBBF24);

  /// Cor de fundo para sucesso (verde claro).
  final Color successBackground = const Color(0xFFD1FAE5);

  /// Cor de texto para sucesso (verde escuro).
  final Color successText = const Color(0xFF065F46);

  /// Cor de fundo para erro (vermelho claro).
  final Color errorBackground = const Color(0xFFFEE2E2);

  /// Cor de texto para erro (vermelho escuro).
  final Color errorText = const Color(0xFF991B1B);

  /// Cor de fundo para aviso (laranja claro).
  final Color warningBackground = const Color(0xFFFEF3C7);

  /// Cor de texto para aviso (laranja escuro).
  final Color warningText = const Color(0xFF92400E);

  /// Cor de fundo para informação (azul claro).
  final Color infoBackground = const Color(0xFFDBEAFE);

  /// Cor de texto para informação (azul escuro).
  final Color infoText = const Color(0xFF1E40AF);
}
