import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Indicador de progresso por etapas.
///
/// Exibe visualização de progresso com etapas numeradas conectadas por linhas.
/// Ocupa toda a largura disponível, distribuindo os passos uniformemente.
///
/// Exemplo de uso:
/// ```dart
/// AbelyProgressIndicator(
///   currentStep: 2,
///   totalSteps: 5,
/// )
/// ```
class AbelyProgressIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final Color? activeColor;
  final Color? inactiveColor;

  const AbelyProgressIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorActive = activeColor ?? Get.theme.colorScheme.primary;
    final colorInactive = inactiveColor ?? Get.theme.colorScheme.outline.withValues(alpha: 0.3);

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final circleSize = 36.0;
        
        // Calcula a largura da linha de progresso
        // A linha vai do centro do primeiro círculo até o centro do círculo atual
        final progressWidth = currentStep > 1
            ? ((currentStep - 1) / (totalSteps - 1)) * (availableWidth - circleSize)
            : 0.0;

        return SizedBox(
          height: circleSize,
          child: Stack(
            children: [
              // Linha de fundo (inativa) - do centro do primeiro ao centro do último círculo
              Positioned(
                left: circleSize / 2,
                right: circleSize / 2,
                top: (circleSize / 2) - 1.5,
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    color: colorInactive,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
              ),
              
              // Linha de progresso (ativa) - do centro do primeiro ao centro do círculo atual
              if (currentStep > 1)
                Positioned(
                  left: circleSize / 2,
                  top: (circleSize / 2) - 1.5,
                  child: Container(
                    width: progressWidth,
                    height: 3,
                    decoration: BoxDecoration(
                      color: colorActive,
                      borderRadius: BorderRadius.circular(1.5),
                    ),
                  ),
                ),
              
              // Círculos dos passos
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(totalSteps, (index) {
                  final stepNumber = index + 1;
                  final isActive = stepNumber <= currentStep;
                  
                  return Container(
                    width: circleSize,
                    height: circleSize,
                    decoration: BoxDecoration(
                      color: isActive ? colorActive : Get.theme.semanticColors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isActive ? colorActive : colorInactive,
                        width: 2.5,
                      ),
                      boxShadow: isActive ? [
                        BoxShadow(
                          color: colorActive.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ] : null,
                    ),
                    child: Center(
                      child: Text(
                        '$stepNumber',
                        style: Get.textTheme.labelMedium?.copyWith(
                          fontSize: 14,
                          color: isActive ? Get.theme.semanticColors.white : colorInactive,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
