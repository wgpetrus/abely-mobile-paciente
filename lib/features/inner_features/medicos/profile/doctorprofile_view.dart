import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
import 'package:abely/features/inner_features/medicos/profile/doctorprofile_controller.dart';
import 'package:abely/features/inner_features/agendamentos/rating/appointmentrating_view.dart';

/// Tela de perfil detalhado do médico.
class DoctorProfileView extends StatelessWidget {
  const DoctorProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorProfileController());

    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surface,
      appBar: AbelyAppBar.withActions(
        title: 'Perfil do Médico',
        showBackButton: true,
        actions: [
          Obx(() => AbelyIconButton.outlined(
                icon: controller.isFavorito.value
                    ? FontAwesomeIcons.solidHeart
                    : FontAwesomeIcons.heart,
                onPressed: controller.toggleFavorito,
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
                  FontAwesomeIcons.userDoctor,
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
                        FontAwesomeIcons.graduationCap,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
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
                        FontAwesomeIcons.briefcase,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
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
                        FontAwesomeIcons.moneyBill,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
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
                        FontAwesomeIcons.locationDot,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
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
                        FontAwesomeIcons.phone,
                        size: 20,
                        color: Get.theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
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
                onPressed: controller.agendarConsulta,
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
                  Get.to(() => const AppointmentRatingView(
                        appointmentId: '6',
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
