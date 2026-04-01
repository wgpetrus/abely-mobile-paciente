import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Botão padronizado do aplicativo.
///
/// Variações:
/// - AbelyButton.primary(): Botão preenchido primário
/// - AbelyButton.secondary(): Botão com borda, sem preenchimento
/// - AbelyButton.tertiary(): Botão apenas texto, sem borda
/// - AbelyButton.text(): Alias para tertiary (compatibilidade)
/// - AbelyButton.icon(): Botão preenchido com ícone e texto
/// - AbelyButton.iconOutlined(): Botão com borda, ícone e texto
///
/// Exemplo:
/// ```dart
/// AbelyButton.primary(
///   text: 'Salvar',
///   onPressed: () => controller.salvar(),
/// )
///
/// AbelyButton.icon(
///   text: 'Adicionar',
///   icon: Icons.add,
///   onPressed: () => controller.adicionar(),
/// )
/// ```
class AbelyButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final bool fullWidth;
  final _ButtonVariant variant;

  const AbelyButton._({
    super.key,
    this.text,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.fullWidth = false,
    required this.variant,
  });

  /// Variação para botão primário preenchido.
  factory AbelyButton.primary({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton._(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      variant: _ButtonVariant.primary,
    );
  }

  /// Variação para botão secundário com borda.
  factory AbelyButton.secondary({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton._(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      variant: _ButtonVariant.secondary,
    );
  }

  /// Variação para botão terciário apenas texto.
  factory AbelyButton.tertiary({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton._(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      variant: _ButtonVariant.tertiary,
    );
  }

  /// Variação para botão apenas texto (alias para tertiary).
  factory AbelyButton.text({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton.tertiary(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
    );
  }

  /// Variação para botão preenchido com ícone e texto.
  factory AbelyButton.icon({
    required String text,
    required IconData icon,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton._(
      text: text,
      icon: icon,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      variant: _ButtonVariant.icon,
    );
  }

  /// Variação para botão com borda, ícone e texto.
  factory AbelyButton.iconOutlined({
    required String text,
    required IconData icon,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool fullWidth = false,
  }) {
    return AbelyButton._(
      text: text,
      icon: icon,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      fullWidth: fullWidth,
      variant: _ButtonVariant.iconOutlined,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isButtonDisabled = isDisabled || isLoading || onPressed == null;

    Widget buttonChild;
    if (isLoading) {
      buttonChild = SizedBox(
        height: 20,
        width: 20,
        child: SpinKitFadingCircle(
          color: _getLoadingColor(),
          size: 20,
        ),
      );
    } else if (icon != null && text != null) {
      buttonChild = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20),
          AbelySpacer.horizontalSmall(),
          Text(
            text!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    } else {
      buttonChild = Text(
        text ?? '',
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    final button = _buildButton(buttonChild, isButtonDisabled);

    if (fullWidth) {
      return SizedBox(
        width: double.infinity,
        child: button,
      );
    }

    return button;
  }

  Widget _buildButton(Widget child, bool isButtonDisabled) {
    switch (variant) {
      case _ButtonVariant.primary:
      case _ButtonVariant.icon:
        return FilledButton(
          onPressed: isButtonDisabled ? null : onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.12),
            disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
            minimumSize: const Size(0, 48),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
          ),
          child: child,
        );

      case _ButtonVariant.secondary:
      case _ButtonVariant.iconOutlined:
        return OutlinedButton(
          onPressed: isButtonDisabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: Get.theme.colorScheme.onSurface,
            disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
            minimumSize: const Size(0, 48),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            side: BorderSide(
              color: Get.theme.colorScheme.outline.withValues(alpha: 0.5),
              width: 1,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
          ),
          child: child,
        );

      case _ButtonVariant.tertiary:
        return TextButton(
          onPressed: isButtonDisabled ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: Get.theme.colorScheme.onSurface,
            disabledForegroundColor: Get.theme.colorScheme.onSurface.withValues(alpha: 0.38),
            minimumSize: const Size(0, 48),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
          ),
          child: child,
        );
    }
  }

  Color _getLoadingColor() {
    switch (variant) {
      case _ButtonVariant.primary:
      case _ButtonVariant.icon:
        return Colors.white;
      case _ButtonVariant.secondary:
      case _ButtonVariant.iconOutlined:
      case _ButtonVariant.tertiary:
        return Get.theme.colorScheme.onSurface;
    }
  }
}

enum _ButtonVariant {
  primary,
  secondary,
  tertiary,
  icon,
  iconOutlined,
}
