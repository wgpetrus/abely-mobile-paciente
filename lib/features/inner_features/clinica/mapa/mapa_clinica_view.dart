import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'mapa_clinica_controller.dart';

/// Tela de localização da clínica com mapa placeholder e informações.
class MapaClinicaView extends StatelessWidget {
  const MapaClinicaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MapaClinicaController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Localização',
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        final clinica = controller.clinica.value;
        if (clinica == null) {
          return Center(
            child: Text('Erro ao carregar informações da clínica'),
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Placeholder do mapa
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      FluentIcons.map_24_regular,
                      size: 48,
                      color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    ),
                    AbelySpacer.small(),
                    Text(
                      'Mapa será implementado em breve',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),

              AbelySpacer.large(),

              // Informações da clínica
              AbelyCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nome da clínica
                    Text(
                      clinica['nome'],
                      style: Get.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    AbelySpacer.medium(),

                    // Endereço completo
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          FluentIcons.location_24_regular,
                          size: 16,
                          color: Get.theme.colorScheme.primary,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${clinica['endereco']['rua']}, ${clinica['endereco']['numero']}',
                                style: Get.textTheme.bodyMedium,
                              ),
                              if (clinica['endereco']['complemento'] != null)
                                Text(
                                  clinica['endereco']['complemento'],
                                  style: Get.textTheme.bodySmall,
                                ),
                              Text(
                                '${clinica['endereco']['bairro']}, ${clinica['endereco']['cidade']} - ${clinica['endereco']['uf']}',
                                style: Get.textTheme.bodyMedium,
                              ),
                              Text(
                                'CEP: ${clinica['endereco']['cep']}',
                                style: Get.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    AbelySpacer.medium(),

                    // Telefone
                    Row(
                      children: [
                        Icon(
                          FluentIcons.phone_24_regular,
                          size: 16,
                          color: Get.theme.colorScheme.primary,
                        ),
                        SizedBox(width: 8),
                        Text(
                          clinica['telefone'],
                          style: Get.textTheme.bodyMedium,
                        ),
                      ],
                    ),

                    AbelySpacer.small(),

                    // Horário de funcionamento
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          FluentIcons.clock_24_regular,
                          size: 16,
                          color: Get.theme.colorScheme.primary,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Horário de Funcionamento:',
                                style: Get.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 4),
                              ...clinica['horarioFuncionamento'].entries.map<Widget>((entry) {
                                final dia = _formatarDiaSemana(entry.key);
                                final horario = entry.value;
                                return Text(
                                  '$dia: $horario',
                                  style: Get.textTheme.bodySmall,
                                );
                              }).toList(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              AbelySpacer.large(),

              // Botões de ação
              AbelyButton.primary(
                text: 'Abrir no Google Maps',
                onPressed: controller.abrirGoogleMaps,
                fullWidth: true,
              ),

              AbelySpacer.medium(),

              AbelyButton.secondary(
                text: 'Copiar Endereço',
                onPressed: controller.copiarEndereco,
                fullWidth: true,
              ),

              AbelySpacer.medium(),

              AbelyButton.text(
                text: 'Ligar para a Clínica',
                onPressed: controller.ligarClinica,
              ),

              AbelySpacer.large(),
            ],
          ),
        );
      }),
    );
  }

  /// Formata o nome do dia da semana para exibição.
  String _formatarDiaSemana(String dia) {
    switch (dia) {
      case 'segunda':
        return 'Segunda-feira';
      case 'terca':
        return 'Terça-feira';
      case 'quarta':
        return 'Quarta-feira';
      case 'quinta':
        return 'Quinta-feira';
      case 'sexta':
        return 'Sexta-feira';
      case 'sabado':
        return 'Sábado';
      case 'domingo':
        return 'Domingo';
      default:
        return dia;
    }
  }
}
