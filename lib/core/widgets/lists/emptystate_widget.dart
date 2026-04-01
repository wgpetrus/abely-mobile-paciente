import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/app_theme.dart';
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
        padding: const EdgeInsets.all(AppSpacing.xxl / 1.5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg / 1.2),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: Get.theme.colorScheme.primary.withValues(alpha: 0.4),
              ),
            ),
            AbelySpacer.large(),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Get.textTheme.bodyLarge?.copyWith(
                fontSize: 15,
                color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                height: 1.5,
              ),
            ),
            if (actionText != null && onActionTap != null) ...[
              const SizedBox(height: 32),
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
