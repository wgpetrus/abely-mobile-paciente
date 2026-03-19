import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';

/// Indicador de progresso por etapas simples.
///
/// Exibe círculos numerados conectados por linhas horizontais.
class AbelyProgressIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const AbelyProgressIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return _buildSimple();
  }

  /// Indicador de progresso - círculos conectados
  Widget _buildSimple() {
    return SizedBox(
      height: 60,
      child: Row(
        children: List.generate(totalSteps * 2 - 1, (index) {
          if (index.isEven) {
            final stepNumber = (index ~/ 2) + 1;
            return _buildCircle(stepNumber, stepNumber <= currentStep);
          } else {
            final stepNumber = (index ~/ 2) + 1;
            return Expanded(
              child: _buildLine(stepNumber < currentStep),
            );
          }
        }),
      ),
    );
  }


  /// Círculo numerado do step
  Widget _buildCircle(int stepNumber, bool isActive) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: isActive
              ? AppColors.primary
              : Get.theme.colorScheme.onSurface.withOpacity(0.3),
          width: 2.5,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          '$stepNumber',
          style: Get.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: isActive
                ? Colors.white
                : Colors.black.withOpacity(0.6),
          ),
        ),
      ),
    );
  }

  /// Linha conectando os círculos
  Widget _buildLine(bool isActive) {
    return Container(
      height: 3,
      margin: EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primary
            : Get.theme.colorScheme.onSurface.withOpacity(0.15),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
