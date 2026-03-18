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
      iconColor: Get.theme.warning,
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
      iconColor: Get.theme.success,
      titleColor: Get.theme.success,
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
      iconColor: Get.theme.error,
      titleColor: Get.theme.error,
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
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      contentPadding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg / 1.2, AppSpacing.lg, AppSpacing.md),
      actionsPadding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
      title: icon != null
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: (iconColor ?? Get.theme.colorScheme.primary).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 32,
                    color: iconColor ?? Get.theme.colorScheme.primary,
                  ),
                ),
                SizedBox(height: AppSpacing.md),
                if (title != null)
                  Text(
                    title!,
                    style: Get.textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? Get.theme.colorScheme.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
              ],
            )
          : title != null
              ? Text(
                  title!,
                  style: Get.textTheme.titleLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: titleColor ?? Get.theme.colorScheme.onSurface,
                  ),
                )
              : null,
      content: Text(
        message,
        style: Get.textTheme.bodyMedium?.copyWith(
          fontSize: 15,
          height: 1.5,
        ),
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
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg / 1.2, vertical: AppSpacing.md),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.medium),
              ),
            ),
            child: Text(
              cancelText!,
              style: Get.textTheme.labelLarge?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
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
              backgroundColor: iconColor ?? Get.theme.colorScheme.primary,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.medium),
              ),
            ),
            child: Text(
              confirmText!,
              style: Get.textTheme.labelLarge?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}
