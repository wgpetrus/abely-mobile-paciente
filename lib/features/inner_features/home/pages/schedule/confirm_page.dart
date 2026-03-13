import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:intl/intl.dart';
import '../scheduleappointment_controller.dart';

/// Sub-página 3: Confirmação do agendamento.
class ConfirmPage extends StatelessWidget {
  const ConfirmPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ScheduleAppointmentController>();

    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AbelyTitle(text: 'Confirmar agendamento'),
          AbelySpacer.medium(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppointmentSummary(controller),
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
                  onPressed: controller.paginaAnterior,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Obx(() => AbelyButton.primary(
                      text: controller.agendamentoId.value.isNotEmpty
                          ? 'Confirmar Reagendamento'
                          : 'Confirmar Agendamento',
                      onPressed: () => _confirmarAgendamento(context, controller),
                      isLoading: controller.carregando.value,
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentSummary(ScheduleAppointmentController controller) {
    return AbelyCard(
      hasShadow: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resumo do agendamento',
            style: Get.textTheme.titleMedium,
          ),
          AbelySpacer.medium(),
          _buildSummaryRow('Data', DateFormat('dd/MM/yyyy').format(controller.dataSelecionada.value!)),
          AbelySpacer.small(),
          _buildSummaryRow('Horário', controller.horarioSelecionado.value),
          AbelySpacer.small(),
          _buildSummaryRow('Valor', 'R\$ ${controller.medico.value!['precoConsulta'].toStringAsFixed(2)}'),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Get.textTheme.bodyMedium,
        ),
        Text(
          value,
          style: Get.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Future<void> _confirmarAgendamento(
      BuildContext context, ScheduleAppointmentController controller) async {
    final isReagendamento = controller.agendamentoId.value.isNotEmpty;
    
    if (isReagendamento) {
      await controller.confirmarReagendamento();
    } else {
      await controller.confirmarAgendamento();
    }

    if (context.mounted) {
      await AbelyDialog.show(
        context,
        AbelyDialog.success(
          message: isReagendamento 
              ? 'Consulta reagendada com sucesso!'
              : 'Consulta agendada com sucesso!',
        ),
      );

      Get.back();
      Get.back();
    }
  }
}