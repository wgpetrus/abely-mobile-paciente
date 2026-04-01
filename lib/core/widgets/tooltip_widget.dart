import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Widget de tooltip padronizado com 3 variações.
///
/// Variações:
/// - simple(): Tooltip pequeno apenas com texto
/// - withTitle(): Tooltip médio com ícone, título e texto
/// - large(): Tooltip grande com área visual, título e texto
///
/// Comportamento:
/// - Tema claro: fundo branco, texto escuro
/// - Tema escuro: fundo escuro, texto branco
class AbelyTooltip extends StatelessWidget {
  final String? title;
  final String message;
  final IconData? icon;
  final Widget? visualArea;
  final _TooltipType _type;

  const AbelyTooltip._({
    required this.message,
    this.title,
    this.icon,
    this.visualArea,
    required _TooltipType type,
  }) : _type = type;

  /// Tooltip simples apenas com texto
  factory AbelyTooltip.simple({
    required String message,
  }) {
    return AbelyTooltip._(
      message: message,
      type: _TooltipType.simple,
    );
  }

  /// Tooltip com ícone, título e texto
  factory AbelyTooltip.withTitle({
    required String title,
    required String message,
    IconData? icon,
  }) {
    return AbelyTooltip._(
      title: title,
      message: message,
      icon: icon ?? FluentIcons.info_24_regular,
      type: _TooltipType.withTitle,
    );
  }

  /// Tooltip grande com área visual (pode receber imagem), título e texto
  factory AbelyTooltip.large({
    required String title,
    required String message,
    Widget? visualArea,
    IconData? icon,
  }) {
    return AbelyTooltip._(
      title: title,
      message: message,
      icon: icon,
      visualArea: visualArea,
      type: _TooltipType.large,
    );
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = Get.isDarkMode ? AppColors.surfaceDark : Colors.white;
    final textColor = Get.isDarkMode ? Colors.white : Get.theme.colorScheme.onSurface;
    final iconColor = Get.isDarkMode ? Colors.white : Get.theme.colorScheme.onSurface;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          constraints: BoxConstraints(
            maxWidth: _type == _TooltipType.large ? 400 : 250,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.medium),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_type == _TooltipType.large && visualArea != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.medium),
                    topRight: Radius.circular(AppRadius.medium),
                  ),
                  child: Container(
                    height: 120,
                    width: double.infinity,
                    child: visualArea,
                  ),
                ),
              ],
              Padding(
                padding: EdgeInsets.all(AppSpacing.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_type != _TooltipType.simple && title != null) ...[
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            Icon(
                              icon,
                              color: iconColor,
                              size: 20,
                            ),
                            AbelySpacer.horizontalSmall(),
                          ],
                          Flexible(
                            child: Text(
                              title!,
                              style: Get.textTheme.titleMedium?.copyWith(
                                color: textColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      AbelySpacer.small(),
                    ],
                    Text(
                      message,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: textColor.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        CustomPaint(
          size: const Size(16, 8),
          painter: _TooltipArrowPainter(color: backgroundColor),
        ),
      ],
    );
  }
}

enum _TooltipType {
  simple,
  withTitle,
  large,
}

/// Painter para desenhar a seta do tooltip
class _TooltipArrowPainter extends CustomPainter {
  final Color color;

  _TooltipArrowPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
