import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:abely/app_theme.dart';
import '../media/avatar_widget.dart';
import '../badge_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Card de agendamento.
///
/// Exemplo:
/// ```dart
/// AbelyAppointmentCard(
///   doctorName: 'Dr. João Silva',
///   doctorSpecialty: 'Cardiologista',
///   date: DateTime.now(),
///   time: '14:00',
///   status: 'agendado',
///   onTap: () {
///     // Ver detalhes do agendamento
///   },
///   onCancelTap: () {
///     // Cancelar agendamento
///   },
///   onRescheduleTap: () {
///     // Reagendar consulta
///   },
/// )
/// ```
class AbelyAppointmentCard extends StatelessWidget {
  final String doctorName;
  final String doctorSpecialty;
  final String? doctorImageUrl;
  final DateTime date;
  final String time;
  final String status;
  final VoidCallback? onTap;
  final VoidCallback? onCancelTap;
  final VoidCallback? onRescheduleTap;

  const AbelyAppointmentCard({
    super.key,
    required this.doctorName,
    required this.doctorSpecialty,
    this.doctorImageUrl,
    required this.date,
    required this.time,
    required this.status,
    this.onTap,
    this.onCancelTap,
    this.onRescheduleTap,
  });

  AbelyBadge _getStatusBadge() {
    switch (status.toLowerCase()) {
      case 'agendado':
        return AbelyBadge.info(text: 'Agendado');
      case 'concluido':
      case 'concluído':
        return AbelyBadge.success(text: 'Concluído');
      case 'cancelado':
        return AbelyBadge.error(text: 'Cancelado');
      default:
        return AbelyBadge.info(text: status);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormatter = DateFormat('dd/MM/yyyy', 'pt_BR');

    return Card(
      elevation: 6,
      shadowColor: Get.theme.colorScheme.shadow.withValues(alpha: 0.25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      color: Get.theme.colorScheme.surface,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AbelyAvatar.medium(
                    imageUrl: doctorImageUrl,
                    name: doctorName,
                  ),
                  AbelySpacer.horizontalMedium(),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctorName,
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: AppSpacing.sm / 1.5),
                        Text(
                          doctorSpecialty,
                          style: Get.textTheme.bodySmall?.copyWith(
                            color:
                                Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  AbelySpacer.horizontalSmall(),
                  _getStatusBadge(),
                ],
              ),
              AbelySpacer.medium(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 18,
                      color: Get.theme.colorScheme.primary,
                    ),
                    AbelySpacer.horizontalSmall(),
                    Text(
                      dateFormatter.format(date),
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    AbelySpacer.horizontalMedium(),
                    Icon(
                      Icons.access_time_rounded,
                      size: 18,
                      color: Get.theme.colorScheme.primary,
                    ),
                    AbelySpacer.horizontalSmall(),
                    Text(
                      time,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              if (status.toLowerCase() == 'agendado' &&
                  (onCancelTap != null || onRescheduleTap != null)) ...[
                AbelySpacer.medium(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (onRescheduleTap != null)
                      TextButton(
                        onPressed: onRescheduleTap,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                        ),
                        child: const Text('Reagendar'),
                      ),
                    if (onCancelTap != null)
                      TextButton(
                        onPressed: onCancelTap,
                        style: TextButton.styleFrom(
                          foregroundColor: Get.theme.error,
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                        ),
                        child: const Text('Cancelar'),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
