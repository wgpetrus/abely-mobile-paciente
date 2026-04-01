import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/rating_widget.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:intl/intl.dart';
import '../../agendar/agendar_consulta_controller.dart';

/// Sub-página 3: Confirmação do reagendamento.
class ReagendarConfirmarPage extends StatelessWidget {
  const ReagendarConfirmarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendarConsultaController>();

    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AbelyTitle(text: 'Confirmar reagendamento'),
          AbelySpacer.medium(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (controller.medico.value != null)
                    _buildDoctorCard(controller.medico.value!),
                  AbelySpacer.large(),
                  if (controller.agendamento_atual.value != null)
                    _buildRescheduleComparison(controller),
                ],
              ),
            ),
          ),
          AbelySpacer.large(),
          Row(
            children: [
              Expanded(
                child: AbelyButton.secondary(
                  text: 'Voltar',
                  onPressed: controller.pagina_anterior,
                ),
              ),
              AbelySpacer.horizontalMedium(),
              Expanded(
                child: Obx(() => AbelyButton.primary(
                      text: 'Confirmar',
                      onPressed: () => _confirmarReagendamento(context, controller),
                      isLoading: controller.carregando.value,
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildDoctorCard(Map<String, dynamic> medico) {
    return AbelyCard(
      hasShadow: true,
      child: Row(
        children: [
          AbelyAvatar.large(
            imageUrl: medico['imagemUrl'],
            name: medico['nome'],
          ),
          AbelySpacer.horizontalMedium(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medico['nome'],
                  style: Get.textTheme.titleMedium,
                ),
                AbelySpacer.small(),
                Text(
                  medico['especialidade'],
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: Get.theme.colorScheme.secondary,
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
        ],
      ),
    );
  }

  Widget _buildRescheduleComparison(AgendarConsultaController controller) {
    final agendamento_atual = controller.agendamento_atual.value!;
    
    return AbelyCard(
      hasShadow: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Comparação do reagendamento',
            style: Get.textTheme.titleMedium,
          ),
          AbelySpacer.medium(),
          _buildComparisonSection(
            'Data atual',
            DateFormat('dd/MM/yyyy').format(agendamento_atual['data']),
            'Nova data',
            DateFormat('dd/MM/yyyy').format(controller.data_selecionada.value!),
          ),
          AbelySpacer.small(),
          _buildComparisonSection(
            'Horário atual',
            agendamento_atual['horario'],
            'Novo horário',
            controller.horario_selecionado.value,
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonSection(String oldLabel, String oldValue, String newLabel, String newValue) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    oldLabel,
                    style: Get.textTheme.bodySmall?.copyWith(
                      color: Get.theme.colorScheme.outline,
                    ),
                  ),
                  Text(
                    oldValue,
                    style: Get.textTheme.bodyMedium?.copyWith(
                      decoration: TextDecoration.lineThrough,
                      color: Get.theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward,
              color: Get.theme.colorScheme.primary,
              size: 20,
            ),
            AbelySpacer.horizontalMedium(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    newLabel,
                    style: Get.textTheme.bodySmall?.copyWith(
                      color: Get.theme.colorScheme.primary,
                    ),
                  ),
                  Text(
                    newValue,
                    style: Get.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Get.theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (oldLabel != 'Horário atual') AbelySpacer.small(),
      ],
    );
  }

  Future<void> _confirmarReagendamento(
      BuildContext context, AgendarConsultaController controller) async {
    await controller.confirmar_reagendamento();

    if (context.mounted) {
      await AbelyDialog.show(
        context,
        AbelyDialog.success(
          message: 'Consulta reagendada com sucesso!',
        ),
      );

      Get.back();
      Get.back();
    }
  }
}