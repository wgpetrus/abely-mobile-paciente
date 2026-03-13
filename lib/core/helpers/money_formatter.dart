import 'package:intl/intl.dart';

/// Formatador de valores monetários do aplicativo.
///
/// Centraliza toda formatação e parsing de valores em Real (R$).
/// Nunca usar NumberFormat ou formatação manual fora deste helper.
///
/// Exemplo de uso:
/// ```dart
/// // Formatar para exibição
/// final formatted = MoneyFormatter.format(150.50); // "R$ 150,50"
///
/// // Parse de string para double
/// final value = MoneyFormatter.parse("R$ 150,50"); // 150.50
///
/// // Formatar sem símbolo
/// final formatted = MoneyFormatter.formatWithoutSymbol(150.50); // "150,50"
/// ```
class MoneyFormatter {
  /// Formata valor double para string com símbolo R$.
  ///
  /// Exemplo: 150.50 -> "R$ 150,50"
  static String format(double value) {
    final formatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
      decimalDigits: 2,
    );
    return formatter.format(value);
  }

  /// Formata valor double para string sem símbolo.
  ///
  /// Exemplo: 150.50 -> "150,50"
  static String formatWithoutSymbol(double value) {
    final formatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: '',
      decimalDigits: 2,
    );
    return formatter.format(value).trim();
  }

  /// Converte string formatada para double.
  ///
  /// Exemplo: "R$ 150,50" -> 150.50
  static double parse(String value) {
    // Remover símbolo e espaços
    final cleaned = value.replaceAll('R\$', '').replaceAll(' ', '').trim();

    // Substituir vírgula por ponto
    final normalized = cleaned.replaceAll('.', '').replaceAll(',', '.');

    return double.tryParse(normalized) ?? 0.0;
  }

  /// Formata valor para input (sem símbolo, para uso em TextField).
  ///
  /// Exemplo: 150.50 -> "150,50"
  static String formatForInput(double value) {
    return formatWithoutSymbol(value);
  }

  /// Valida se string é um valor monetário válido.
  static bool isValid(String value) {
    final cleaned = value.replaceAll('R\$', '').replaceAll(' ', '').trim();
    final normalized = cleaned.replaceAll('.', '').replaceAll(',', '.');
    return double.tryParse(normalized) != null;
  }
}
