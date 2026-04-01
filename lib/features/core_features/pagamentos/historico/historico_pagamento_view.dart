import 'package:abely/app_theme.dart';
import 'package:abely/core/helpers/money_formatter.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/badge_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/lists/emptystate_widget.dart';
import 'package:abely/core/widgets/navigation/tabbar_widget.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/features/core_features/pagamentos/historico/historico_pagamento_controller.dart';
import 'package:abely/features/core_features/pagamentos/detalhes/detalhes_pagamento_view.dart';
import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Tela de histórico de pagamentos do paciente.
class HistoricoPagamentoView extends StatelessWidget {
  const HistoricoPagamentoView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HistoricoPagamentoController());

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Pagamentos',
        showBackButton: true,
      ),
      body: Column(
        children: [
          _buildTabBar(controller),
          Expanded(
            child: Obx(() {
              if (controller.carregando.value) {
                return AbelyLoading.fullScreen();
              }

              if (controller.pagamentos_exibidos.isEmpty) {
                return AbelyEmptyState(
                  icon: FluentIcons.receipt_24_regular,
                  message: 'Nenhum pagamento encontrado',
                );
              }

              return _buildPaymentList(controller);
            }),
          ),
        ],
      ),
    );
  }

  /// Constrói barra de abas para filtros.
  Widget _buildTabBar(HistoricoPagamentoController controller) {
    return Obx(
      () => AbelyTabBar(
        tabs: const ['Todos', 'Pagos', 'Pendentes', 'Cancelados'],
        currentIndex: controller.aba_atual.value,
        onTap: (index) {
          controller.aba_atual.value = index;
          final status = ['Todos', 'Pagos', 'Pendentes', 'Cancelados'][index];
          controller.filtrar_por_status(status);
        },
      ),
    );
  }

  /// Constrói lista de pagamentos.
  Widget _buildPaymentList(HistoricoPagamentoController controller) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: controller.pagamentos_exibidos.length,
      itemBuilder: (context, index) {
        final pagamento = controller.pagamentos_exibidos[index];
        return _buildPaymentCard(pagamento);
      },
    );
  }

  /// Constrói card de pagamento individual.
  Widget _buildPaymentCard(Map<String, dynamic> pagamento) {
    final medico_id = pagamento['medico_id'] as String;
    final medico = MockData.getMedicoById(medico_id);
    final medico_nome = medico?['nome'] ?? 'Médico não encontrado';
    final especialidade = medico?['especialidade'] ?? '';

    final valor = pagamento['valor'] as double;
    final status = pagamento['status'] as String;
    final forma_pagamento = pagamento['forma_pagamento'] as String;
    final data_pagamento = pagamento['data_pagamento'] as DateTime?;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AbelyCard(
        onTap: () {
          Get.to(() => DetalhesPagamentoView(paymentId: pagamento['id'] as String));
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // ícone do método de pagamento
              _buildPaymentMethodIcon(forma_pagamento),
              
              AbelySpacer.horizontalMedium(),
              
              // informações do pagamento
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // data do pagamento (destacada)
                    Text(
                      _formatar_data(data_pagamento),
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Get.theme.colorScheme.primary,
                      ),
                    ),
                    
                    AbelySpacer.small(),
                    
                    // nome do médico
                    Text(
                      medico_nome,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    
                    AbelySpacer.small(),
                    
                    // especialidade
                    Text(
                      especialidade,
                      style: Get.textTheme.bodySmall?.copyWith(
                        color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    
                    AbelySpacer.small(),
                    
                    // valor e status
                    Row(
                      children: [
                        Text(
                          MoneyFormatter.format(valor),
                          style: Get.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        AbelySpacer.horizontalMedium(),
                        
                        _buildStatusBadge(status),
                      ],
                    ),
                  ],
                ),
              ),
              
              // ícone de navegação
              Icon(
                FluentIcons.chevron_right_24_regular,
                size: 16,
                color: Get.theme.colorScheme.onSurface.withOpacity(0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Constrói ícone do método de pagamento.
  Widget _buildPaymentMethodIcon(String forma_pagamento) {
    IconData icone;
    Color cor;

    switch (forma_pagamento.toLowerCase()) {
      case 'pix':
        icone = FluentIcons.qr_code_24_regular;
        cor = Get.theme.colorScheme.secondary;
        break;
      case 'cartão de crédito':
      case 'cartão de débito':
        icone = FluentIcons.payment_24_regular;
        cor = Get.theme.colorScheme.primary;
        break;
      case 'boleto':
        icone = FluentIcons.scan_24_regular;
        cor = Get.theme.colorScheme.tertiary;
        break;
      case 'pagar na clínica':
        icone = FluentIcons.money_24_regular;
        cor = Get.theme.success;
        break;
      default:
        icone = FluentIcons.money_24_regular;
        cor = Get.theme.colorScheme.onSurface;
    }

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: cor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icone,
        color: cor,
        size: 24,
      ),
    );
  }

  /// Constrói badge de status do pagamento.
  Widget _buildStatusBadge(String status) {
    switch (status.toLowerCase()) {
      case 'pago':
        return AbelyBadge.success(text: 'Pago');
      case 'pendente':
        return AbelyBadge.warning(text: 'Pendente');
      case 'cancelado':
        return AbelyBadge.error(text: 'Cancelado');
      default:
        return AbelyBadge.info(text: status);
    }
  }

  /// Formata data para exibição.
  String _formatar_data(DateTime? data) {
    if (data == null) {
      return 'Data não disponível';
    }

    final formatter = DateFormat('dd/MM/yyyy', 'pt_BR');
    return formatter.format(data);
  }
}
