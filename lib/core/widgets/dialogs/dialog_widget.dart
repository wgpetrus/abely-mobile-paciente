import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Dialog padronizado do aplicativo.
///
/// Fornece variações para diferentes tipos de diálogos:
/// - confirm: Dialog de confirmação com ações
/// - alert: Dialog de alerta simples
/// - success: Dialog de sucesso
/// - error: Dialog de erro
///
/// Exemplo:
/// ```dart
/// await AbelyDialog.show(
///   context,
///   AbelyDialog.confirm(
///     message: 'Deseja realmente sair?',
///     onConfirm: () {
///       // Executar ação de confirmação
///     },
///   ),
/// );
/// ```
class AbelyDialog extends StatelessWidget {
  final String? title;
  final String message;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Color? titleColor;
  final IconData? icon;
  final Color? iconColor;

  const AbelyDialog({
    super.key,
    this.title,
    required this.message,
    this.confirmText,
    this.cancelText,
    this.onConfirm,
    this.onCancel,
    this.titleColor,
    this.icon,
    this.iconColor,
  });

  /// Variação para dialog de confirmação.
  ///
  /// Exibe botões de confirmar e cancelar.
  factory AbelyDialog.confirm({
    String? title,
    required String message,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return AbelyDialog(
      title: title ?? 'Confirmação',
      message: message,
      confirmText: confirmText ?? 'Confirmar',
      cancelText: cancelText ?? 'Cancelar',
      onConfirm: onConfirm,
      onCancel: onCancel,
    );
  }

  /// Variação para dialog de alerta.
  ///
  /// Exibe apenas botão de fechar.
  factory AbelyDialog.alert({
    String? title,
    required String message,
    String? confirmText,
  }) {
    return AbelyDialog(
      title: title ?? 'Atenção',
      message: message,
      confirmText: confirmText ?? 'OK',
      icon: Icons.info_outline,
      iconColor: Get.theme.semanticColors.warning,
    );
  }

  /// Variação para dialog de sucesso.
  ///
  /// Exibe ícone de sucesso e botão de fechar.
  factory AbelyDialog.success({
    String? title,
    required String message,
    String? confirmText,
  }) {
    return AbelyDialog(
      title: title ?? 'Sucesso',
      message: message,
      confirmText: confirmText ?? 'OK',
      icon: Icons.check_circle_outline,
      iconColor: Get.theme.semanticColors.success,
      titleColor: Get.theme.semanticColors.success,
    );
  }

  /// Variação para dialog de erro.
  ///
  /// Exibe ícone de erro e botão de fechar.
  factory AbelyDialog.error({
    String? title,
    required String message,
    String? confirmText,
  }) {
    return AbelyDialog(
      title: title ?? 'Erro',
      message: message,
      confirmText: confirmText ?? 'OK',
      icon: Icons.error_outline,
      iconColor: Get.theme.semanticColors.error,
      titleColor: Get.theme.semanticColors.error,
    );
  }

  /// Exibe o dialog.
  ///
  /// Retorna true se confirmado, false se cancelado, null se fechado.
  static Future<bool?> show(BuildContext context, AbelyDialog dialog) {
    return showDialog<bool>(
      context: context,
      builder: (context) => dialog,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      title: icon != null
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 48,
                  color: iconColor ?? Get.theme.colors.primary,
                ),
                const SizedBox(height: 12),
                if (title != null)
                  Text(
                    title!,
                    style: Get.textTheme.headlineSmall?.copyWith(
                      color: titleColor ?? Get.theme.colors.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
              ],
            )
          : title != null
              ? Text(
                  title!,
                  style: Get.textTheme.headlineSmall?.copyWith(
                    color: titleColor ?? Get.theme.colors.primary,
                  ),
                )
              : null,
      content: Text(
        message,
        style: Get.textTheme.bodyMedium,
        textAlign: TextAlign.center,
      ),
      actions: [
        if (cancelText != null)
          TextButton(
            onPressed: () {
              if (onCancel != null) {
                onCancel!();
              }
              Navigator.of(context).pop(false);
            },
            child: Text(
              cancelText!,
              style: Get.textTheme.labelLarge?.copyWith(
                color: Get.theme.semanticColors.greyMedium,
              ),
            ),
          ),
        if (confirmText != null)
          FilledButton(
            onPressed: () {
              if (onConfirm != null) {
                onConfirm!();
              }
              Navigator.of(context).pop(true);
            },
            style: FilledButton.styleFrom(
              backgroundColor: Get.theme.colors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(confirmText!),
          ),
      ],
    );
  }
}
