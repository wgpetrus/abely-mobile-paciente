import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/navigation/tabbar_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/features/core_features/agendamentos/consultas/receitas/receitas_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

/// Tela de visualização de receitas médicas do paciente.
class ReceitasView extends StatelessWidget {
  const ReceitasView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReceitasController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Minhas Receitas',
      ),
      body: Column(
        children: [
          Obx(() => AbelyTabBar(
            tabs: const ['Todas', 'Ativas', 'Vencidas'],
            currentIndex: controller.aba_atual.value,
            onTap: (index) {
              controller.aba_atual.value = index;
              final status = ['Todas', 'Ativas', 'Vencidas'][index];
              controller.filtrar_por_status(status);
            },
          )),
          Expanded(
            child: Obx(() {
              if (controller.carregando.value) {
                return AbelyLoading.fullScreen();
              }

              if (controller.receitas.isEmpty) {
                return AbelyEmptyState(
                  icon: FluentIcons.document_text_24_regular,
                  message: 'Nenhuma receita encontrada',
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.receitas.length,
                itemBuilder: (context, index) {
                  return _buildReceitaCard(
                    context,
                    controller,
                    controller.receitas[index],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildReceitaCard(
    BuildContext context,
    ReceitasController controller,
    Map<String, dynamic> receita,
  ) {
    final data_emissao = receita['data_emissao'] as DateTime;
    final validade = receita['validade'] as DateTime;
    final status = receita['status'] as String;
    final medicamentos = receita['medicamentos'] as List;

    return AbelyCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header com médico e status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      receita['medicoNome'],
                      style: Get.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      receita['medicoCRM'],
                      style: Get.textTheme.bodySmall?.copyWith(
                        color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              status == 'ativa'
                  ? AbelyBadge.success(text: 'Ativa')
                  : AbelyBadge.error(text: 'Vencida'),
            ],
          ),
          AbelySpacer.small(),

          // Datas
          Row(
            children: [
              Icon(
                FluentIcons.calendar_24_regular,
                size: 14,
                color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
              ),
              AbelySpacer.horizontalSmall(),
              Text(
                'Emissão: ${DateFormat('dd/MM/yyyy').format(data_emissao)}',
                style: Get.textTheme.bodySmall,
              ),
              AbelySpacer.horizontalMedium(),
              Icon(
                FluentIcons.clock_24_regular,
                size: 14,
                color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
              ),
              AbelySpacer.horizontalSmall(),
              Text(
                'Validade: ${DateFormat('dd/MM/yyyy').format(validade)}',
                style: Get.textTheme.bodySmall,
              ),
            ],
          ),
          AbelySpacer.small(),

          // Medicamentos (máximo 3)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Medicamentos:',
                  style: Get.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                AbelySpacer.small(),
                ...medicamentos.take(3).map((med) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Row(
                      children: [
                        Icon(
                          FluentIcons.pill_24_regular,
                          size: 12,
                          color: Get.theme.colorScheme.primary,
                        ),
                        AbelySpacer.horizontalSmall(),
                        Expanded(
                          child: Text(
                            '${med['nome']} - ${med['dosagem']}',
                            style: Get.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                if (medicamentos.length > 3)
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(
                      '+ ${medicamentos.length - 3} medicamento(s)',
                      style: Get.textTheme.bodySmall?.copyWith(
                        color: Get.theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          AbelySpacer.small(),

          // Botões de ação
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AbelyIconButton(
                icon: FluentIcons.eye_24_regular,
                onPressed: () => _mostrarDialogPDF(context, controller, receita['id']),
              ),
              AbelySpacer.horizontalSmall(),
              AbelyIconButton(
                icon: FluentIcons.share_24_regular,
                onPressed: () => controller.compartilhar_receita(receita['id']),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _mostrarDialogPDF(
    BuildContext context,
    ReceitasController controller,
    String receitaId,
  ) {
    AbelyDialog.show(
      context,
      AbelyDialog.alert(
        title: 'Visualizar Receita',
        message: 'Visualização de PDF será implementada em breve',
        confirmText: 'Ok',
      ),
    );
  }
}
