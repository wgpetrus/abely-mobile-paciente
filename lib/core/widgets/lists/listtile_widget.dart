import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// List tile padronizado do aplicativo.
///
/// Componente para exibir itens em listas com título, subtítulo,
/// ícone/widget à esquerda e à direita, seguindo Material Design 3.
class AbelyListTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  const AbelyListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
        child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                AbelySpacer.horizontalMedium(),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Get.textTheme.bodyLarge?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: AppSpacing.sm / 1.5),
                      Text(
                        subtitle!,
                        style: Get.textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                AbelySpacer.horizontalMedium(),
                trailing!,
              ],
            ],
        ),
      ),
    );
  }
}
