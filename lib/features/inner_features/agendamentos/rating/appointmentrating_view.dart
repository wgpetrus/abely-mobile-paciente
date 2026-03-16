import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/inputs/switch_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/features/inner_features/agendamentos/rating/appointmentrating_controller.dart';
import 'package:abely/features/inner_features/agendamentos/rating/ratingsuccess_view.dart';
import 'package:intl/intl.dart';

/// Tela de avaliação de consulta
class AppointmentRatingView extends StatelessWidget {
  final String appointmentId;

  const AppointmentRatingView({
    super.key,
    required this.appointmentId,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentRatingController());
    controller.carregarDadosConsulta(appointmentId);

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Avaliar Consulta',
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.carregando.value && controller.agendamento == null) {
          return AbelyLoading.fullScreen();
        }

        final agendamento = controller.agendamento;
        final medico = controller.medico;
        
        if (agendamento == null || medico == null) {
          return Center(
            child: Text('Consulta não encontrada'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildConsultaCard(agendamento, medico),
              AbelySpacer.large(),
              _buildAvaliacaoGeral(controller),
              AbelySpacer.large(),
              _buildComentario(controller),
              AbelySpacer.large(),
              _buildAspectosEspecificos(controller),
              AbelySpacer.large(),
              _buildRecomendacao(controller),
              AbelySpacer.xlarge(),
              _buildBotoes(controller, context),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildConsultaCard(Map<String, dynamic> agendamento, Map<String, dynamic> medico) {
    final data = agendamento['data'] as DateTime;
    final hora = agendamento['horario'] as String;

    return AbelyCard(
      child: Row(
        children: [
          AbelyAvatar.large(
            imageUrl: medico['imagemUrl'],
            name: medico['nome'],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medico['nome'],
                  style: Get.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  medico['especialidade'],
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${DateFormat('dd/MM/yyyy').format(data)} às $hora',
                  style: Get.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvaliacaoGeral(AppointmentRatingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Como foi sua experiência?'),
        AbelySpacer.medium(),
        Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final estrela = index + 1;
                final preenchida = estrela <= controller.avaliacaoGeral.value;

                return GestureDetector(
                  onTap: () => controller.avaliacaoGeral.value = estrela,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: preenchida
                          ? Get.theme.semanticColors.amber.withValues(alpha: 0.1)
                          : Get.theme.semanticColors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      preenchida
                          ? FontAwesomeIcons.solidStar
                          : FontAwesomeIcons.star,
                      size: 36,
                      color: preenchida
                          ? Get.theme.semanticColors.amber
                          : Get.theme.colorScheme.onSurface.withValues(alpha: 0.2),
                    ),
                  ),
                );
              }),
            )),
      ],
    );
  }

  Widget _buildComentario(AppointmentRatingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Deixe um comentário (opcional)'),
        AbelySpacer.small(),
        TextFormField(
          controller: controller.comentarioController,
          maxLines: 5,
          maxLength: 500,
          style: Get.textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: 'Compartilhe sua experiência...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Get.theme.colorScheme.outline,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Get.theme.colorScheme.primary,
                width: 2,
              ),
            ),
            filled: true,
            fillColor: Get.theme.colorScheme.surface,
            counterText: '',
          ),
        ),
        const SizedBox(height: 6),
        Obx(() => Text(
              '${controller.comentarioLength.value}/500',
              style: Get.textTheme.bodySmall?.copyWith(
                color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            )),
      ],
    );
  }

  Widget _buildAspectosEspecificos(AppointmentRatingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Avalie aspectos específicos'),
        AbelySpacer.small(),
        AbelyCard(
          child: Column(
            children: [
              _buildAspectoRating(
                'Pontualidade',
                controller.pontualidade,
              ),
              const SizedBox(height: 12),
              _buildAspectoRating(
                'Atenção',
                controller.atencao,
              ),
              const SizedBox(height: 12),
              _buildAspectoRating(
                'Ambiente',
                controller.ambiente,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAspectoRating(String label, RxInt rating) {
    return AbelyListTile(
      title: label,
      trailing: Obx(() => Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(5, (index) {
              final estrela = index + 1;
              final preenchida = estrela <= rating.value;

              return GestureDetector(
                onTap: () => rating.value = estrela,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: preenchida
                        ? Get.theme.semanticColors.amber.withValues(alpha: 0.1)
                        : Get.theme.semanticColors.transparent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    preenchida
                        ? FontAwesomeIcons.solidStar
                        : FontAwesomeIcons.star,
                    size: 18,
                    color: preenchida
                        ? Get.theme.semanticColors.amber
                        : Get.theme.colorScheme.onSurface.withValues(alpha: 0.2),
                  ),
                ),
              );
            }),
          )),
    );
  }

  Widget _buildRecomendacao(AppointmentRatingController controller) {
    return Obx(() => AbelySwitch(
          label: 'Recomendaria este profissional?',
          value: controller.recomendaria.value,
          onChanged: (valor) => controller.recomendaria.value = valor,
        ));
  }

  Widget _buildBotoes(
      AppointmentRatingController controller, BuildContext context) {
    return Obx(() => Column(
          children: [
            AbelyButton.primary(
              text: 'Enviar Avaliação',
              onPressed: controller.carregando.value
                  ? null
                  : () => _enviarAvaliacao(controller, context),
              isLoading: controller.carregando.value,
              fullWidth: true,
            ),
            AbelySpacer.small(),
            AbelyButton.text(
              text: 'Pular',
              onPressed: controller.carregando.value
                  ? null
                  : () => Get.back(),
            ),
          ],
        ));
  }

  Future<void> _enviarAvaliacao(
      AppointmentRatingController controller, BuildContext context) async {
    if (!controller.validarAvaliacao()) {
      AbelySnackbar.warning('Selecione uma avaliação');
      return;
    }

    final sucesso = await controller.enviarAvaliacao();

    if (sucesso) {
      // Navega para tela de sucesso usando Get.off para substituir a tela atual
      Get.off(() => const RatingSuccessView());
    }
  }
}
