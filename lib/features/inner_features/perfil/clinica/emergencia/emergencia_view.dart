import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'emergencia_controller.dart';

/// Tela de contatos de emergência da clínica e serviços públicos.
class EmergenciaView extends StatelessWidget {
  const EmergenciaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EmergenciaController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Emergência',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card de aviso
            AbelyCard(
              padding: const EdgeInsets.all(12),
              child: Container(
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(
                      FluentIcons.warning_24_filled,
                      color: Get.theme.colorScheme.error,
                      size: 24,
                    ),
                    AbelySpacer.horizontalMedium(),
                    Expanded(
                      child: Text(
                        'Em caso de emergência grave, ligue 192 (SAMU) ou 193 (Bombeiros)',
                        style: Get.textTheme.bodyMedium?.copyWith(
                          color: Get.theme.colorScheme.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            AbelySpacer.large(),

            // Contatos da Clínica
            AbelyTitle(text: 'Contatos da Clínica'),
            AbelySpacer.medium(),

            Obx(() {
              return Column(
                children: controller.contatos.map((contato) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AbelyCard(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _obter_icone_contato(contato['icone']),
                                color: Get.theme.colorScheme.primary,
                                size: 20,
                              ),
                              AbelySpacer.horizontalSmall(),
                              Expanded(
                                child: Text(
                                  contato['tipo'],
                                  style: Get.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          AbelySpacer.horizontalSmall(),
                          Text(
                            contato['telefone'],
                            style: Get.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          AbelySpacer.horizontalSmall(),
                          Text(
                            contato['horario'],
                            style: Get.textTheme.bodySmall?.copyWith(
                              color: Get.theme.colorScheme.onSurface.withOpacity(0.7),
                            ),
                          ),
                          AbelySpacer.horizontalMedium(),
                          Row(
                            children: [
                              AbelyIconButton(
                                icon: FluentIcons.phone_24_regular,
                                onPressed: () => controller.ligar(contato['telefone']),
                              ),
                              AbelySpacer.horizontalSmall(),
                              if (contato['icone'] == 'whatsapp')
                                AbelyIconButton(
                                  icon: FluentIcons.chat_24_regular,
                                  onPressed: () => controller.abrir_whatsapp(contato['telefone']),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            }),

            AbelySpacer.large(),

            // Serviços de Emergência
            AbelyTitle(text: 'Serviços de Urgência'),
            AbelySpacer.medium(),

            AbelyCard(
              padding: const EdgeInsets.all(6),
              child: Column(
                children: [
                  AbelyListTile(
                    title: 'SAMU - Serviço de Atendimento Móvel de Urgência',
                    subtitle: '192',
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        FluentIcons.vehicle_truck_24_regular,
                        color: Get.theme.colorScheme.error,
                        size: 20,
                      ),
                    ),
                    trailing: AbelyIconButton(
                      icon: FluentIcons.phone_24_regular,
                      onPressed: () => controller.ligar('192'),
                    ),
                  ),
                  AbelyListTile(
                    title: 'Bombeiros',
                    subtitle: '193',
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        FluentIcons.fire_24_regular,
                        color: Get.theme.colorScheme.error,
                        size: 20,
                      ),
                    ),
                    trailing: AbelyIconButton(
                      icon: FluentIcons.phone_24_regular,
                      onPressed: () => controller.ligar('193'),
                    ),
                  ),
                  AbelyListTile(
                    title: 'Polícia Militar',
                    subtitle: '190',
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        FluentIcons.shield_24_regular,
                        color: Get.theme.colorScheme.primary,
                        size: 20,
                      ),
                    ),
                    trailing: AbelyIconButton(
                      icon: FluentIcons.phone_24_regular,
                      onPressed: () => controller.ligar('190'),
                    ),
                  ),
                ],
              ),
            ),

            AbelySpacer.large(),
          ],
        ),
      ),
    );
  }

  IconData _obter_icone_contato(String iconType) {
    switch (iconType) {
      case 'phone':
        return FluentIcons.phone_24_regular;
      case 'whatsapp':
        return FluentIcons.chat_24_regular;
      default:
        return FluentIcons.phone_24_regular;
    }
  }
}