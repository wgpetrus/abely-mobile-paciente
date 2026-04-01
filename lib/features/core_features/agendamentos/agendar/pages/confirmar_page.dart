import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:intl/intl.dart';
import '../agendar_consulta_controller.dart';
import '../../../pagamentos/pagamento_view.dart';

/// Sub-página 3: Confirmação do agendamento.
class ConfirmarPage extends StatelessWidget {
  const ConfirmarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendarConsultaController>();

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
                  onPressed: controller.pagina_anterior,
                ),
              ),
              AbelySpacer.horizontalMedium(),
              Expanded(
                child: Obx(() => AbelyButton.primary(
                      text: controller.agendamento_id.value.isNotEmpty
                          ? 'Confirmar Reagendamento'
                          : 'Confirmar',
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

  Widget _buildAppointmentSummary(AgendarConsultaController controller) {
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
          _buildSummaryRow('Data', DateFormat('dd/MM/yyyy').format(controller.data_selecionada.value!)),
          AbelySpacer.small(),
          _buildSummaryRow('Horário', controller.horario_selecionado.value),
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
      BuildContext context, AgendarConsultaController controller) async {
    final esta_reagendando = controller.agendamento_id.value.isNotEmpty;
    
    if (esta_reagendando) {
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
    } else {
      // Novo fluxo: navegar para tela de pagamento
      final medico = controller.medico.value!;
      final agendamentoData = {
        'medicoNome': medico['nome'],
        'medicoFoto': medico['imagemUrl'],
        'especialidade': medico['especialidade'],
        'data': DateFormat('dd/MM/yyyy').format(controller.data_selecionada.value!),
        'hora': controller.horario_selecionado.value,
        'valor': medico['precoConsulta'],
      };

      Get.to(() => PagamentoView(agendamento: agendamentoData));
    }
  }
}