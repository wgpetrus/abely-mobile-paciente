import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../app_theme.dart';
import '../media/avatar_widget.dart';
import '../badge_widget.dart';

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
        borderRadius: BorderRadius.circular(16),
      ),
      color: Get.theme.colorScheme.surface,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AbelyAvatar.medium(
                    imageUrl: doctorImageUrl,
                    name: doctorName,
                  ),
                  const SizedBox(width: 12),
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
                        const SizedBox(height: 4),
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
                  const SizedBox(width: 8),
                  _getStatusBadge(),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 18,
                      color: Get.theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      dateFormatter.format(date),
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(
                      Icons.access_time_rounded,
                      size: 18,
                      color: Get.theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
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
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (onRescheduleTap != null)
                      TextButton(
                        onPressed: onRescheduleTap,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        child: const Text('Reagendar'),
                      ),
                    if (onCancelTap != null)
                      TextButton(
                        onPressed: onCancelTap,
                        style: TextButton.styleFrom(
                          foregroundColor: Get.theme.semanticColors.error,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
