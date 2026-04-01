import 'package:abely/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Card horizontal genérico para agendamentos e médicos.
///
/// IMPORTANTE: Título da seção deve ser adicionado na Home, não no widget.
///
/// Variações:
/// - `.appointment()` - Card de agendamento (data + horário)
/// - `.doctor()` - Card de médico (localização + experiência)
class AbelyHorizontalCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String? secondaryInfo;
  final String imageUrl;
  final String? bottomLeftText;
  final String? bottomRightBadge;
  final VoidCallback? onTap;
  final VoidCallback? onActionTap;
  final double? width;

  const AbelyHorizontalCard({
    super.key,
    required this.name,
    required this.specialty,
    this.secondaryInfo,
    required this.imageUrl,
    this.bottomLeftText,
    this.bottomRightBadge,
    this.onTap,
    this.onActionTap,
    this.width,
  });

  /// Variação para agendamentos.
  factory AbelyHorizontalCard.appointment({
    required String doctorName,
    required String doctorSpecialty,
    required String appointmentType,
    required String doctorImageUrl,
    required DateTime date,
    required String time,
    VoidCallback? onTap,
    VoidCallback? onActionTap,
    double? width,
  }) {
    return AbelyHorizontalCard(
      name: doctorName,
      specialty: doctorSpecialty,
      secondaryInfo: appointmentType,
      imageUrl: doctorImageUrl,
      bottomLeftText: _formatDate(date),
      bottomRightBadge: time,
      onTap: onTap,
      onActionTap: onActionTap,
      width: width,
    );
  }

  /// Variação para médicos disponíveis.
  factory AbelyHorizontalCard.doctor({
    required String doctorName,
    required String doctorSpecialty,
    required String location,
    required String experience,
    required String doctorImageUrl,
    VoidCallback? onTap,
    VoidCallback? onActionTap,
    double? width,
  }) {
    return AbelyHorizontalCard(
      name: doctorName,
      specialty: doctorSpecialty,
      secondaryInfo: experience,
      imageUrl: doctorImageUrl,
      bottomLeftText: location,
      bottomRightBadge: null,
      onTap: onTap,
      onActionTap: onActionTap,
      width: width,
    );
  }

  static String _formatDate(DateTime date) {
    final months = [
      'Janeiro',
      'Fevereiro',
      'Março',
      'Abril',
      'Maio',
      'Junho',
      'Julho',
      'Agosto',
      'Setembro',
      'Outubro',
      'Novembro',
      'Dezembro',
    ];

    return '${date.day} de ${months[date.month - 1]}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final cardWidth = width ?? MediaQuery.of(context).size.width * 0.80;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: cardWidth,
        height: 150,
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? AppColors.surfaceDark
              : AppColors.neutralWhite,
          borderRadius: BorderRadius.circular(AppRadius.medium),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.sm),
          child: Stack(
            children: [
              Row(
                children: [
                  _buildDoctorImage(),
                  AbelySpacer.horizontalSmall(),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildDoctorInfo(),
                          AbelySpacer.medium(),
                          _buildDivider(),
                          AbelySpacer.medium(),
                          _buildDateTime(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              _buildActionButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.medium),
      child: Image.network(
        imageUrl,
        width: 100,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 100,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Get.isDarkMode
                  ? AppColors.neutralMuted
                  : AppColors.neutralDisabled,
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            child: Icon(
              FluentIcons.person_24_filled,
              size: 32,
              color: AppColors.neutralWhite,
            ),
          );
        },
      ),
    );
  }

  Widget _buildDoctorInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          style: Get.textTheme.headlineLarge?.copyWith(
            color: Get.isDarkMode
                ? AppColors.neutralWhite
                : AppColors.neutralLoud,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        AbelySpacer.small(),
        Text(
          secondaryInfo != null 
              ? '$specialty • $secondaryInfo' 
              : specialty,
          style: Get.textTheme.bodyMedium?.copyWith(
            color: Get.isDarkMode
                ? AppColors.neutralMuted
                : AppColors.neutralNormal,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      color: Get.isDarkMode
          ? AppColors.neutralMuted.withOpacity(0.3)
          : AppColors.borderLine,
    );
  }

  Widget _buildDateTime() {
    if (bottomLeftText == null) return const SizedBox.shrink();

    return Row(
      children: [
        // Ícone de localização para médicos
        if (bottomRightBadge == null) ...[
          Icon(
            FluentIcons.location_24_regular,
            size: 16,
            color: Get.theme.colorScheme.primary,
          ),
          AbelySpacer.horizontalSmall(),
        ],
        Expanded(
          child: Text(
            bottomLeftText!,
            style: Get.textTheme.bodyMedium?.copyWith(
              color: Get.isDarkMode
                  ? AppColors.neutralWhite
                  : AppColors.neutralLoud,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        // Badge de horário para agendamentos
        if (bottomRightBadge != null) ...[
          AbelySpacer.horizontalMedium(),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(AppRadius.medium),
            ),
            child: Text(
              bottomRightBadge!,
              style: Get.textTheme.labelSmall?.copyWith(
                color: AppColors.neutralWhite,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildActionButton() {
    return Positioned(
      top: 0,
      right: 0,
      child: GestureDetector(
        onTap: onActionTap,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.primary,
            shape: BoxShape.circle,
          ),
          child: Icon(
            FluentIcons.arrow_up_right_24_regular,
            size: 16,
            color: AppColors.neutralWhite,
          ),
        ),
      ),
    );
  }

}



