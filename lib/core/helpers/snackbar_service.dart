import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:abely/app_theme.dart';

/// Serviço centralizado para exibição de snackbars no aplicativo.
///
/// Fornece métodos estáticos para exibir mensagens de sucesso, erro,
/// informação e aviso com configuração padronizada.
///
/// Exemplo:
/// ```dart
/// SnackbarService.success('Perfil salvo com sucesso');
/// SnackbarService.error('Erro ao salvar perfil');
/// SnackbarService.info('Verifique sua conexão');
/// SnackbarService.warning('Atenção: dados incompletos');
/// ```
class SnackbarService {
  /// Exibe snackbar de sucesso com cor verde.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void success(String message, {Duration? duration}) {
    Get.snackbar(
      'Sucesso',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.semanticColors.success,
      colorText: Colors.white,
      icon: const FaIcon(
        FontAwesomeIcons.circleCheck,
        color: Colors.white,
      ),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  /// Exibe snackbar de erro com cor vermelha.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void error(String message, {Duration? duration}) {
    Get.snackbar(
      'Erro',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.semanticColors.error,
      colorText: Colors.white,
      icon: const FaIcon(
        FontAwesomeIcons.circleXmark,
        color: Colors.white,
      ),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  /// Exibe snackbar informativo com cor azul.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void info(String message, {Duration? duration}) {
    Get.snackbar(
      'Informação',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.semanticColors.info,
      colorText: Colors.white,
      icon: const FaIcon(
        FontAwesomeIcons.circleInfo,
        color: Colors.white,
      ),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  /// Exibe snackbar de aviso com cor laranja.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void warning(String message, {Duration? duration}) {
    Get.snackbar(
      'Atenção',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.semanticColors.warning,
      colorText: Colors.white,
      icon: const FaIcon(
        FontAwesomeIcons.triangleExclamation,
        color: Colors.white,
      ),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: duration ?? const Duration(seconds: 3),
    );
  }
}
