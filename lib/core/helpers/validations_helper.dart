import 'package:get/get.dart';

/// Helper de validações reutilizáveis do aplicativo.
///
/// Centraliza todas as validações genéricas de formulários.
/// Validações específicas de feature devem ficar no controller da feature.
class ValidationsHelper {
  /// Validação de campo obrigatório genérico.
  static String? Function(String?) required(String mensagem) {
    return (String? valor) {
      if (valor == null || valor.trim().isEmpty) {
        return mensagem;
      }
      return null;
    };
  }

  /// Validação de email.
  static String? email(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Email é obrigatório';
    }
    if (!GetUtils.isEmail(valor)) {
      return 'Email inválido';
    }
    return null;
  }

  /// Validação de CPF.
  static String? cpf(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'CPF é obrigatório';
    }

    final cpfLimpo = valor.replaceAll(RegExp(r'[^\d]'), '');

    if (cpfLimpo.length != 11) {
      return 'CPF deve ter 11 dígitos';
    }

    if (RegExp(r'^(\d)\1{10}$').hasMatch(cpfLimpo)) {
      return 'CPF inválido';
    }

    return null;
  }

  /// Validação de telefone.
  static String? telefone(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'Telefone é obrigatório';
    }

    final telefoneLimpo = valor.replaceAll(RegExp(r'[^\d]'), '');

    if (telefoneLimpo.length != 11) {
      return 'Telefone deve ter 11 dígitos';
    }

    return null;
  }

  /// Validação de CEP.
  static String? cep(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'CEP é obrigatório';
    }

    final cepLimpo = valor.replaceAll(RegExp(r'[^\d]'), '');

    if (cepLimpo.length != 8) {
      return 'CEP deve ter 8 dígitos';
    }

    return null;
  }
}
