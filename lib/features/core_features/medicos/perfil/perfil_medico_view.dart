import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/container_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/rating_widget.dart';
import 'package:abely/core/helpers/money_formatter.dart';
import 'package:abely/features/core_features/medicos/perfil/perfil_medico_controller.dart';
import 'package:abely/features/core_features/agendamentos/avaliacao/avaliar_agendamento_view.dart';

/// Tela de perfil detalhado do médico.
class PerfilMedicoView extends StatelessWidget {
  const PerfilMedicoView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PerfilMedicoController());

    return Scaffold(
      appBar: AbelyAppBar.withActions(
        title: 'Perfil do Médico',
        showBackButton: true,
        actions: [
          Obx(() => AbelyIconButton(
                icon: controller.esta_favoritado.value
                    ? FluentIcons.heart_24_filled
                    : FluentIcons.heart_24_regular,
                onPressed: controller.toggle_favorito,
              )),
        ],
      ),
      body: Obx(() {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        final medico = controller.medico.value;
        if (medico == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  FluentIcons.doctor_24_regular,
                  size: 64,
                  color: Get.theme.colorScheme.outline,
                ),
                AbelySpacer.medium(),
                Text(
                  'Médico não encontrado',
                  style: Get.textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header com foto, nome e avaliação
              Center(
                child: Column(
                  children: [
                    AbelyAvatar.xlarge(
                      imageUrl: medico['imagemUrl'],
                      name: medico['nome'],
                    ),
                    AbelySpacer.medium(),
                    AbelyTitle(
                      text: medico['nome'],
                      alignment: TextAlign.center,
                    ),
                    AbelySpacer.small(),
                    Text(
                      medico['especialidade'],
                      style: Get.textTheme.bodyLarge?.copyWith(
                        color: Get.theme.colorScheme.primary,
                      ),
                    ),
                    AbelySpacer.small(),
                    AbelyRating(
                      rating: medico['avaliacao'].toDouble(),
                      showNumber: true,
                    ),
                  ],
                ),
              ),

              AbelySpacer.large(),

              // Sobre
              if (medico['bio'] != null) ...[
                AbelyTitle(text: 'Sobre'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    medico['bio'],
                    style: Get.textTheme.bodyMedium,
                  ),
                ),
                AbelySpacer.medium(),
              ],

              // Formação
              if (medico['formacao'] != null) ...[
                AbelyTitle(text: 'Formação'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        FluentIcons.hat_graduation_24_regular,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      AbelySpacer.horizontalMedium(),
                      Expanded(
                        child: Text(
                          medico['formacao'],
                          style: Get.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                AbelySpacer.medium(),
              ],

              // Experiência
              if (medico['experiencia'] != null) ...[
                AbelyTitle(text: 'Experiência'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        FluentIcons.briefcase_24_regular,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      AbelySpacer.horizontalMedium(),
                      Text(
                        medico['experiencia'],
                        style: Get.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                AbelySpacer.medium(),
              ],

              // Horários disponíveis
              if (medico['horariosDisponiveis'] != null &&
                  (medico['horariosDisponiveis'] as List).isNotEmpty) ...[
                AbelyTitle(text: 'Horários Disponíveis'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: (medico['horariosDisponiveis'] as List)
                        .map((horario) => Chip(
                              label: Text(horario),
                              backgroundColor:
                                  Get.theme.colorScheme.primaryContainer,
                              labelStyle: TextStyle(
                                color: Get.theme.colorScheme.onPrimaryContainer,
                              ),
                            ))
                        .toList(),
                  ),
                ),
                AbelySpacer.medium(),
              ],

              // Valor da consulta
              if (medico['precoConsulta'] != null) ...[
                AbelyTitle(text: 'Valor da Consulta'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        FluentIcons.money_24_regular,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      AbelySpacer.horizontalMedium(),
                      Text(
                        MoneyFormatter.format(medico['precoConsulta']),
                        style: Get.textTheme.titleMedium?.copyWith(
                          color: Get.theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                AbelySpacer.medium(),
              ],

              // Endereço
              if (medico['endereco'] != null) ...[
                AbelyTitle(text: 'Endereço'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        FluentIcons.location_24_regular,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      AbelySpacer.horizontalMedium(),
                      Expanded(
                        child: Text(
                          medico['endereco'],
                          style: Get.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                AbelySpacer.medium(),
              ],

              // Telefone
              if (medico['telefone'] != null) ...[
                AbelyTitle(text: 'Contato'),
                AbelySpacer.small(),
                AbelyContainer(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        FluentIcons.phone_24_regular,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      AbelySpacer.horizontalMedium(),
                      Text(
                        medico['telefone'],
                        style: Get.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                AbelySpacer.xlarge(),
              ],

              // Botão de agendar
              AbelyButton.primary(
                text: 'Agendar Consulta',
                onPressed: controller.agendar_consulta,
                fullWidth: true,
              ),

              AbelySpacer.medium(),

              // TEMPORÁRIO: Botão de teste para avaliação de consulta
              // Motivo: Como ainda não temos consultas reais concluídas no sistema,
              // este botão permite testar a funcionalidade de avaliação usando dados mockados.
              // Remover quando houver fluxo completo de consultas (agendamento -> realização -> avaliação)
              AbelyButton.secondary(
                text: 'Avaliar Consulta (Teste)',
                onPressed: () {
                  // Usa ID de agendamento mockado para teste
                  Get.to(() => const AvaliarAgendamentoView(
                        appointment_id: '6',
                      ));
                },
                fullWidth: true,
              ),

              AbelySpacer.medium(),
            ],
          ),
        );
      }),
    );
  }
}
