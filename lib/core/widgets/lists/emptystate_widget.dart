import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Estado vazio padronizado do aplicativo.
///
/// Componente para exibir quando não há dados disponíveis,
/// com ícone, mensagem e opcionalmente um botão de ação.
class AbelyEmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? actionText;
  final VoidCallback? onActionTap;

  const AbelyEmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.actionText,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: Get.theme.colorScheme.onSurface.withOpacity(0.3),
            ),
            AbelySpacer.medium(),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Get.textTheme.bodyLarge?.copyWith(
                color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            if (actionText != null && onActionTap != null) ...[
              AbelySpacer.large(),
              AbelyButton.primary(
                text: actionText!,
                onPressed: onActionTap,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
