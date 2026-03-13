import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../media/avatar_widget.dart';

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

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: Get.theme.colorScheme.primaryContainer,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Próxima Consulta',
                style: Get.textTheme.labelMedium?.copyWith(
                  color: Get.theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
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
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          doctorSpecialty,
                          style: Get.textTheme.bodySmall?.copyWith(
                            color:
                                Get.theme.colorScheme.onSurface.withOpacity(0.6),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Get.theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      dateFormatter.format(date),
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      Icons.access_time,
                      size: 16,
                      color: Get.theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      time,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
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
