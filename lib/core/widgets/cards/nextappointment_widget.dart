import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:intl/intl.dart';
import '../media/avatar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Card de próximo agendamento para tela inicial.
///
/// Exemplo:
/// ```dart
/// AbelyNextAppointmentCard(
///   doctorName: 'Dr. João Silva',
///   doctorSpecialty: 'Cardiologista',
///   date: DateTime.now(),
///   time: '14:00',
///   onTap: () {
///     // Ver detalhes do agendamento
///   },
/// )
/// ```
class AbelyNextAppointmentCard extends StatelessWidget {
  final String doctorName;
  final String doctorSpecialty;
  final String? doctorImageUrl;
  final DateTime date;
  final String time;
  final VoidCallback? onTap;

  const AbelyNextAppointmentCard({
    super.key,
    required this.doctorName,
    required this.doctorSpecialty,
    this.doctorImageUrl,
    required this.date,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormatter = DateFormat('dd/MM/yyyy', 'pt_BR');

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Get.theme.colorScheme.primary.withValues(alpha: 0.08),
            Get.theme.colorScheme.secondary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(AppRadius.large),
        border: Border.all(
          color: Get.theme.colorScheme.primary.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Row(
                  children: [
                    Icon(
                      Icons.event_available_rounded,
                      size: 20,
                      color: Get.theme.colorScheme.primary,
                    ),
                    AbelySpacer.horizontalSmall(),
                    Text(
                      'Próxima Consulta',
                      style: Get.textTheme.labelLarge?.copyWith(
                        color: Get.theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                AbelySpacer.medium(),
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
                              color: Get.theme.colorScheme.onSurface
                                  .withValues(alpha: 0.6),
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                AbelySpacer.medium(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(AppRadius.medium),
                    boxShadow: [
                      BoxShadow(
                        color: Get.theme.colorScheme.primary
                            .withValues(alpha: 0.15),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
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
              ],
            ),
        ),
      ),
    );
  }
}
