import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'mapa_clinica_controller.dart';

/// Tela de localização da clínica com mapa interativo.
class MapaClinicaView extends StatelessWidget {
  const MapaClinicaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MapaClinicaController());

    // listener para exibir feedback na view
    ever(controller.mensagem_feedback, (mensagem) {
      if (mensagem != null && controller.tipo_feedback.value != null) {
        if (controller.tipo_feedback.value == 'sucesso') {
          AbelySnackbar.success(mensagem);
        } else {
          AbelySnackbar.error(mensagem);
        }
        controller.mensagem_feedback.value = null;
        controller.tipo_feedback.value = null;
      }
    });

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
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Mapa interativo
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                  border: Border.all(
                    color: Get.theme.colorScheme.outline.withValues(alpha: 0.2),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: clinica.coordenadas,
                    initialZoom: 15.0,
                    minZoom: 10.0,
                    maxZoom: 18.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'health.abely.app',
                      // cache de tiles não implementado ainda pois requer package adicional (flutter_cache_manager) e configuração de storage local - prioridade baixa para MVP
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: clinica.coordenadas,
                          width: 40,
                          height: 40,
                          child: Icon(
                            FluentIcons.location_24_filled,
                            color: Get.theme.colorScheme.primary,
                            size: 40,
                          ),
                        ),
                      ],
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
                      clinica.nome,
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
                        AbelySpacer.horizontalSmall(),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${clinica.endereco.rua}, ${clinica.endereco.numero}',
                                style: Get.textTheme.bodyMedium,
                              ),
                              if (clinica.endereco.complemento != null)
                                Text(
                                  clinica.endereco.complemento!,
                                  style: Get.textTheme.bodySmall,
                                ),
                              Text(
                                '${clinica.endereco.bairro}, ${clinica.endereco.cidade} - ${clinica.endereco.uf}',
                                style: Get.textTheme.bodyMedium,
                              ),
                              Text(
                                'CEP: ${clinica.endereco.cep}',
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
                        AbelySpacer.horizontalSmall(),
                        Text(
                          clinica.telefone,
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
                        AbelySpacer.horizontalSmall(),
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
                              AbelySpacer.small(),
                              ...clinica.horario_funcionamento.entries.map((entry) {
                                return Text(
                                  '${entry.key}: ${entry.value}',
                                  style: Get.textTheme.bodySmall,
                                );
                              }),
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
                onPressed: controller.abrir_google_maps,
                fullWidth: true,
              ),

              AbelySpacer.medium(),

              AbelyButton.secondary(
                text: 'Copiar Endereço',
                onPressed: controller.copiar_endereco,
                fullWidth: true,
              ),

              AbelySpacer.medium(),

              Row(
                children: [
                  Expanded(
                    child: AbelyButton.text(
                      text: 'Ligar',
                      onPressed: controller.ligar_clinica,
                    ),
                  ),
                  AbelySpacer.horizontalMedium(),
                  Expanded(
                    child: AbelyButton.text(
                      text: 'WhatsApp',
                      onPressed: controller.abrir_whatsapp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
