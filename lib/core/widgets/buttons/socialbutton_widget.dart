import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Tipo de provedor de login social.
enum SocialProvider {
  google,
  apple,
  instagram,
}

/// Botão de login social com logo do provedor.
///
/// Widget padronizado para autenticação via redes sociais.
/// Google e Instagram usam Brand colorido, Apple usa Bootstrap monocromático.
class AbelySocialButton extends StatelessWidget {
  final SocialProvider provider;
  final String text;
  final VoidCallback? onPressed;

  const AbelySocialButton({
    super.key,
    required this.provider,
    required this.text,
    this.onPressed,
  });

  /// Botão de login com Google.
  factory AbelySocialButton.google({
    String? text,
    VoidCallback? onPressed,
  }) {
    return AbelySocialButton(
      provider: SocialProvider.google,
      text: text ?? 'Continuar com Google',
      onPressed: onPressed,
    );
  }

  /// Botão de login com Apple.
  factory AbelySocialButton.apple({
    String? text,
    VoidCallback? onPressed,
  }) {
    return AbelySocialButton(
      provider: SocialProvider.apple,
      text: text ?? 'Continuar com Apple',
      onPressed: onPressed,
    );
  }

  /// Botão de login com Instagram.
  ///
  /// IMPORTANTE: Login com Instagram = Login com Facebook (mesma API)
  /// Referência: Comentário do Figma
  factory AbelySocialButton.instagram({
    String? text,
    VoidCallback? onPressed,
  }) {
    return AbelySocialButton(
      provider: SocialProvider.instagram,
      text: text ?? 'Continuar com Instagram',
      onPressed: onPressed,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: Get.isDarkMode ? AppColors.surfaceDark : AppColors.neutralWhite,
          borderRadius: BorderRadius.circular(AppRadius.medium),
          border: Border.all(
            color: Get.isDarkMode
                ? AppColors.borderLine.withValues(alpha: 0.2)
                : AppColors.borderLine,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIcon(),
            AbelySpacer.horizontalMedium(),
            Text(
              text,
              style: Get.textTheme.bodyLarge?.copyWith(
                color: Get.isDarkMode
                    ? AppColors.neutralWhite
                    : AppColors.neutralLoud,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    switch (provider) {
      case SocialProvider.google:
        return Brand(
          Brands.google,
          size: 24,
        );
      case SocialProvider.apple:
        return Icon(
          Bootstrap.apple,
          size: 24,
          color: Get.isDarkMode
              ? AppColors.neutralWhite
              : AppColors.neutralLoud,
        );
      case SocialProvider.instagram:
        return Brand(
          Brands.instagram,
          size: 24,
        );
    }
  }
}



