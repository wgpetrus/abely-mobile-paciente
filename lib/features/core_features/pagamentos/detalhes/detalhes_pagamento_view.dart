import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/container_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/scaffold/divider_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/lists/listtile_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/core/helpers/money_formatter.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'detalhes_pagamento_controller.dart';

/// Tela de detalhes do pagamento
class DetalhesPagamentoView extends StatelessWidget {
  final String paymentId;

  const DetalhesPagamentoView({
    super.key,
    required this.paymentId,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetalhesPagamentoController());
    
    // Carrega detalhes ao entrar na tela
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.carregar_detalhes(paymentId);
    });

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Detalhes do Pagamento',
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.carregando.value) {
          return AbelyLoading.fullScreen();
        }

        final pagamento = controller.pagamento.value;
        if (pagamento == null) {
          return Center(
            child: Text('Pagamento não encontrado'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStatusCard(context, pagamento),
              AbelySpacer.medium(),
              _buildConsultaSection(context, pagamento),
              AbelySpacer.medium(),
              _buildPagamentoSection(context, pagamento),
              AbelySpacer.medium(),
              _buildValoresSection(context, pagamento),
              AbelySpacer.large(),
              _buildActions(context, controller, pagamento),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildStatusCard(BuildContext context, Map<String, dynamic> pagamento) {
    final status = pagamento['status'] as String;
    final valor_total = pagamento['valor_total'] as double;

    IconData statusIcon;
    Color statusColor;
    Widget badge;

    switch (status) {
      case 'pago':
        statusIcon = FluentIcons.checkmark_circle_24_filled;
        statusColor = Get.theme.colorScheme.primary;
        badge = AbelyBadge.success(text: 'Pago');
        break;
      case 'pendente':
        statusIcon = FluentIcons.clock_24_regular;
        statusColor = Get.theme.warning;
        badge = AbelyBadge.warning(text: 'Pendente');
        break;
      case 'cancelado':
        statusIcon = FluentIcons.dismiss_circle_24_filled;
        statusColor = Get.theme.error;
        badge = AbelyBadge.error(text: 'Cancelado');
        break;
      default:
        statusIcon = FluentIcons.circle_24_regular;
        statusColor = Get.theme.colorScheme.onSurface.withValues(alpha: 0.6);
        badge = AbelyBadge.info(text: status);
    }

    return SizedBox(
      width: double.infinity,
      child: AbelyCard(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Ícone de status com fundo circular
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                statusIcon,
                size: 40,
                color: statusColor,
              ),
            ),
            
            AbelySpacer.medium(),
            
            // Badge de status
            badge,
            
            AbelySpacer.small(),
            
            // Label "Valor Total"
            Text(
              'Valor Total',
              style: Get.textTheme.bodySmall?.copyWith(
                color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                letterSpacing: 0.5,
              ),
            ),
            
            const SizedBox(height: 4),
            
            // Valor em destaque
            Text(
              MoneyFormatter.format(valor_total),
              style: Get.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Get.theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConsultaSection(BuildContext context, Map<String, dynamic> pagamento) {
    final medico_id = pagamento['medico_id'] as String;
    final medico = MockData.getMedicoById(medico_id);

    if (medico == null) {
      return const SizedBox.shrink();
    }

    final agendamento_id = pagamento['agendamento_id'] as String;
    final agendamento = MockData.getAgendamentoById(agendamento_id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Consulta'),
        AbelySpacer.small(),
        AbelyCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              AbelyAvatar.medium(
                imageUrl: medico['imagemUrl'] as String?,
                name: medico['nome'] as String,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medico['nome'] as String,
                      style: Get.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      medico['especialidade'] as String,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                    if (agendamento != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        '${_formatDate(agendamento['data'] as DateTime)} às ${agendamento['horario']}',
                        style: Get.textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPagamentoSection(BuildContext context, Map<String, dynamic> pagamento) {
    final forma_pagamento = pagamento['forma_pagamento'] as String;
    final data_pagamento = pagamento['data_pagamento'] as DateTime?;
    final numero_transacao = pagamento['numero_transacao'] as String?;
    final status = pagamento['status'] as String;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Pagamento'),
        AbelySpacer.small(),
        AbelyCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              AbelyListTile(
                title: 'Forma de Pagamento',
                subtitle: forma_pagamento,
                leading: Icon(_getPaymentIcon(forma_pagamento)),
              ),
              if (data_pagamento != null)
                AbelyListTile(
                  title: 'Data do Pagamento',
                  subtitle: _formatDate(data_pagamento),
                  leading: const Icon(FluentIcons.calendar_24_regular),
                ),
              if (numero_transacao != null)
                AbelyListTile(
                  title: 'Número da Transação',
                  subtitle: numero_transacao,
                  leading: const Icon(FluentIcons.number_symbol_24_regular),
                ),
              AbelyListTile(
                title: 'Status',
                subtitle: status,
                leading: const Icon(FluentIcons.info_24_regular),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildValoresSection(BuildContext context, Map<String, dynamic> pagamento) {
    final valor = pagamento['valor'] as double;
    final taxas = pagamento['taxas'] as double? ?? 0.0;
    final descontos = pagamento['descontos'] as double? ?? 0.0;
    final valor_total = pagamento['valor_total'] as double;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Valores'),
        AbelySpacer.small(),
        AbelyContainer(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              _buildValorRow('Consulta', valor),
              if (taxas > 0) ...[
                AbelySpacer.small(),
                _buildValorRow('Taxas', taxas),
              ],
              if (descontos > 0) ...[
                AbelySpacer.small(),
                _buildValorRow('Descontos', -descontos, isDiscount: true),
              ],
              AbelySpacer.small(),
              const AbelyDivider(),
              AbelySpacer.small(),
              _buildValorRow('Total', valor_total, isTotal: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildValorRow(String label, double valor, {bool isDiscount = false, bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Get.textTheme.bodyMedium?.copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          MoneyFormatter.format(valor),
          style: Get.textTheme.bodyMedium?.copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isDiscount
                ? Get.theme.success
                : isTotal
                    ? Get.theme.colorScheme.primary
                    : null,
          ),
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context, DetalhesPagamentoController controller, Map<String, dynamic> pagamento) {
    final status = pagamento['status'] as String;

    return Column(
      children: [
        AbelyButton.primary(
          text: 'Baixar Recibo',
          fullWidth: true,
          onPressed: () {
            controller.baixar_recibo();
            AbelySnackbar.info('Download do recibo iniciado');
          },
        ),
        if (status == 'pago') ...[
          AbelySpacer.small(),
          AbelyButton.secondary(
            text: 'Solicitar Reembolso',
            fullWidth: true,
            onPressed: () => _mostrarDialogReembolso(context, controller),
          ),
        ],
      ],
    );
  }

  void _mostrarDialogReembolso(BuildContext context, DetalhesPagamentoController controller) {
    AbelyDialog.show(
      context,
      AbelyDialog.confirm(
        title: 'Solicitar Reembolso',
        message: 'Deseja realmente solicitar o reembolso deste pagamento? A solicitação será analisada em até 5 dias úteis.',
        confirmText: 'Solicitar',
        cancelText: 'Cancelar',
        onConfirm: () async {
          Get.back();
          await controller.confirmar_reembolso();
          AbelySnackbar.success('Solicitação de reembolso enviada com sucesso!');
        },
      ),
    );
  }

  IconData _getPaymentIcon(String forma_pagamento) {
    switch (forma_pagamento.toLowerCase()) {
      case 'pix':
        return FluentIcons.qr_code_24_regular;
      case 'cartão de crédito':
      case 'cartão de débito':
        return FluentIcons.payment_24_regular;
      case 'boleto':
        return FluentIcons.scan_24_regular;
      case 'pagar na clínica':
        return FluentIcons.money_24_regular;
      default:
        return FluentIcons.wallet_24_regular;
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'jan', 'fev', 'mar', 'abr', 'mai', 'jun',
      'jul', 'ago', 'set', 'out', 'nov', 'dez'
    ];
    return '${date.day} de ${months[date.month - 1]} de ${date.year}';
  }
}
