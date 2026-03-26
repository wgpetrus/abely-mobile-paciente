import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/app_theme.dart';

/// Serviço centralizado para exibição de snackbars no aplicativo.
///
/// Implementa toasts simples (success, info, warning) e snackbars customizados (error).
///
/// Exemplo:
/// ```dart
/// SnackbarService.success('Perfil salvo com sucesso');
/// SnackbarService.info('Verifique sua conexão');
/// SnackbarService.warning('Atenção: dados incompletos');
/// SnackbarService.error('Erro ao processar');
/// SnackbarService.errorWithButton('Erro ao salvar', onAction: () => tentar());
/// ```
class SnackbarService {
  /// Exibe toast de sucesso com cor verde.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void success(String message, {Duration? duration}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: duration?.inSeconds ?? 3,
      backgroundColor: AppColors.success.withValues(alpha: 0.9),
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  /// Exibe toast informativo com cor azul.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void info(String message, {Duration? duration}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: duration?.inSeconds ?? 3,
      backgroundColor: AppColors.secondary.withValues(alpha: 0.9),
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  /// Exibe toast de aviso com cor amarela.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 3 segundos)
  static void warning(String message, {Duration? duration}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: duration?.inSeconds ?? 3,
      backgroundColor: AppColors.warning.withValues(alpha: 0.9),
      textColor: Colors.black,
      fontSize: 16.0,
    );
  }

  /// Exibe snackbar de erro sem botão.
  ///
  /// [message] Mensagem a ser exibida
  /// [duration] Duração da exibição (padrão: 4 segundos)
  static void error(String message, {Duration? duration}) {
    Get.rawSnackbar(
      messageText: _buildErrorSnackbar(message: message),
      backgroundColor: AppColors.error.withValues(alpha: 0.9),
      borderRadius: AppRadius.medium,
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      duration: duration ?? const Duration(seconds: 4),
      snackPosition: SnackPosition.BOTTOM,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
    );
  }

  /// Exibe snackbar de erro com botão de ação.
  ///
  /// [message] Mensagem a ser exibida
  /// [buttonText] Texto do botão (padrão: 'Ação')
  /// [onAction] Callback executado ao clicar no botão
  /// [duration] Duração da exibição (padrão: 5 segundos)
  static void errorWithButton(
    String message, {
    String buttonText = 'Ação',
    VoidCallback? onAction,
    Duration? duration,
  }) {
    Get.rawSnackbar(
      messageText: _buildErrorSnackbarWithButton(
        message: message,
        buttonText: buttonText,
        onAction: onAction,
      ),
      backgroundColor: AppColors.error.withValues(alpha: 0.9),
      borderRadius: AppRadius.medium,
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      duration: duration ?? const Duration(seconds: 5),
      snackPosition: SnackPosition.BOTTOM,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
    );
  }

  /// Constrói widget de snackbar de erro sem botão.
  static Widget _buildErrorSnackbar({required String message}) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Atenção',
                style: Get.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                message,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        GestureDetector(
          onTap: () => Get.closeCurrentSnackbar(),
          child: Icon(
            FluentIcons.dismiss_24_regular,
            color: Colors.white,
            size: 20,
          ),
        ),
      ],
    );
  }

  /// Constrói widget de snackbar de erro com botão.
  static Widget _buildErrorSnackbarWithButton({
    required String message,
    required String buttonText,
    VoidCallback? onAction,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Atenção',
                style: Get.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                message,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.closeCurrentSnackbar();
                    },
                    child: Text(
                      'Saiba mais',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  GestureDetector(
                    onTap: () {
                      Get.closeCurrentSnackbar();
                      onAction?.call();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(AppRadius.small),
                      ),
                      child: Text(
                        buttonText,
                        style: Get.textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        GestureDetector(
          onTap: () => Get.closeCurrentSnackbar(),
          child: Icon(
            FluentIcons.dismiss_24_regular,
            color: Colors.white,
            size: 20,
          ),
        ),
      ],
    );
  }
}
