import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely/core/widgets/scaffold/appbar_widget.dart';
import 'package:abely/core/widgets/scaffold/container_widget.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/cards/card_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/inputs/checkbox_widget.dart';
import 'package:abely/core/widgets/inputs/radio_widget.dart';
import 'package:abely/core/widgets/media/avatar_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/helpers/money_formatter.dart';
import 'package:abely/core/helpers/default_formatters.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'pagamento_controller.dart';
import 'sucesso/sucesso_pagamento_view.dart';

/// Tela de sele��o de m�todo de pagamento e processamento.
class PagamentoView extends StatelessWidget {
  final Map<String, dynamic>? agendamento;

  const PagamentoView({super.key, this.agendamento});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PagamentoController());
    
    // Definir dados do agendamento se fornecidos
    if (agendamento != null) {
      controller.definir_agendamento(agendamento!);
    }

    return Scaffold(
      appBar: AbelyAppBar.simple(
        title: 'Pagamento',
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.carregando.value && controller.agendamento.value == null) {
          return AbelyLoading.fullScreen();
        }

        return SingleChildScrollView(
          child: AbelyContainer(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildResumoAgendamento(controller),
                AbelySpacer.large(),
                _buildSelecaoMetodoPagamento(controller),
                AbelySpacer.large(),
                _buildCamposEspecificos(controller),
                AbelySpacer.xlarge(),
                _buildBotoes(context, controller),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildResumoAgendamento(PagamentoController controller) {
    final agend = controller.agendamento.value;
    if (agend == null) return const SizedBox.shrink();

    return AbelyCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AbelyAvatar.medium(
                imageUrl: agend['medicoFoto'],
                name: agend['medicoNome'],
              ),
              AbelySpacer.horizontalMedium(),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      agend['medicoNome'] ?? '',
                      style: Get.textTheme.titleMedium,
                    ),
                    Text(
                      agend['especialidade'] ?? '',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AbelySpacer.small(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Data e Hora',
                    style: Get.textTheme.bodySmall?.copyWith(
                      color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  Text(
                    '${agend['data']} �s ${agend['hora']}',
                    style: Get.textTheme.bodyMedium,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Valor',
                    style: Get.textTheme.bodySmall?.copyWith(
                      color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  Text(
                    MoneyFormatter.format(agend['valor'] ?? 0.0),
                    style: Get.textTheme.titleMedium?.copyWith(
                      color: Get.theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelecaoMetodoPagamento(PagamentoController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Forma de Pagamento'),
        AbelySpacer.small(),
        _buildMetodoPagamentoOption(controller, 'Pix', FluentIcons.payment_24_regular),
        _buildMetodoPagamentoOption(controller, 'Cart�o de cr�dito', FluentIcons.payment_24_regular),
        _buildMetodoPagamentoOption(controller, 'Cart�o de d�bito', FluentIcons.payment_24_regular),
        _buildMetodoPagamentoOption(controller, 'Boleto', FluentIcons.scan_24_regular),
        _buildMetodoPagamentoOption(controller, 'Pagar na cl�nica', FluentIcons.building_24_regular),
      ],
    );
  }

  Widget _buildMetodoPagamentoOption(
    PagamentoController controller,
    String metodo,
    IconData icon,
  ) {
    return Obx(() => AbelyRadio<String>(
      label: metodo,
      value: metodo,
      groupValue: controller.forma_pagamento_selecionada.value,
      onChanged: (valor) {
        controller.forma_pagamento_selecionada.value = valor;
      },
    ));
  }

  Widget _buildCamposEspecificos(PagamentoController controller) {
    return Obx(() {
      final metodo = controller.forma_pagamento_selecionada.value;

      if (metodo == null) {
        return const SizedBox.shrink();
      }

      if (metodo == 'Pix') {
        return _buildCamposPix(controller);
      } else if (metodo == 'Cart�o de cr�dito' || metodo == 'Cart�o de d�bito') {
        return _buildCamposCartao(controller);
      } else if (metodo == 'Boleto') {
        return _buildCamposBoleto();
      } else if (metodo == 'Pagar na cl�nica') {
        return _buildCamposClinica();
      }

      return const SizedBox.shrink();
    });
  }

  Widget _buildCamposPix(PagamentoController controller) {
    const codigoPix = '00020126580014br.gov.bcb.pix0136a1b2c3d4-e5f6-7890-abcd-ef1234567890520400005303986540550.005802BR5925CLINICA ABELY LTDA6009SAO PAULO62070503***63041D3D';
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Pagamento via Pix'),
        AbelySpacer.small(),
        AbelyCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // Placeholder para QR Code
              AbelyContainer(
                padding: const EdgeInsets.all(24),
                color: Get.theme.colorScheme.surface,
                child: Column(
                  children: [
                    Icon(
                      FluentIcons.qr_code_24_regular,
                      size: 120,
                      color: Get.theme.colorScheme.onSurface.withOpacity(0.3),
                    ),
                    AbelySpacer.small(),
                    Text(
                      'Escaneie o QR Code',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              AbelySpacer.medium(),
              Text(
                'Ou copie o c�digo Pix Copia e Cola',
                style: Get.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              AbelySpacer.small(),
              AbelyContainer(
                padding: const EdgeInsets.all(12),
                color: Get.theme.colorScheme.surface,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        codigoPix,
                        style: Get.textTheme.bodySmall?.copyWith(
                          fontFamily: 'monospace',
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AbelySpacer.horizontalSmall(),
                    AbelyIconButton(
                      icon: FluentIcons.copy_24_regular,
                      onPressed: () {
                        AbelySnackbar.success('Código Pix copiado!');
                      },
                    ),
                  ],
                ),
              ),
              AbelySpacer.small(),
              Text(
                'Expira em 15 minutos',
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.error,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCamposCartao(PagamentoController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Dados do Cart�o'),
        AbelySpacer.small(),
        AbelyTextField(
          label: 'N�mero do Cart�o',
          hint: '0000 0000 0000 0000',
          controller: controller.numero_cartao_controller,
          keyboardType: TextInputType.number,
          inputFormatters: [DefaultFormatters.creditCard],
        ),
        AbelySpacer.medium(),
        AbelyTextField(
          label: 'Nome no Cart�o',
          hint: 'Como est� impresso no cart�o',
          controller: controller.nome_cartao_controller,
          keyboardType: TextInputType.name,
        ),
        AbelySpacer.medium(),
        Row(
          children: [
            Expanded(
              child: AbelyTextField(
                label: 'Validade',
                hint: 'MM/AA',
                controller: controller.validade_controller,
                keyboardType: TextInputType.number,
                inputFormatters: [DefaultFormatters.cardExpiry],
              ),
            ),
            AbelySpacer.horizontalMedium(),
            Expanded(
              child: AbelyTextField(
                label: 'CVV',
                hint: '000',
                controller: controller.cvv_controller,
                keyboardType: TextInputType.number,
                inputFormatters: [DefaultFormatters.cardCvv],
              ),
            ),
          ],
        ),
        AbelySpacer.medium(),
        Obx(() => AbelyCheckbox(
          label: 'Salvar cart�o para pr�ximas compras',
          value: controller.salvar_cartao.value,
          onChanged: (valor) {
            controller.salvar_cartao.value = valor ?? false;
          },
        )),
      ],
    );
  }

  Widget _buildCamposBoleto() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Pagamento via Boleto'),
        AbelySpacer.small(),
        AbelyCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(
                FluentIcons.scan_24_regular,
                size: 48,
                color: Get.theme.colorScheme.primary,
              ),
              AbelySpacer.medium(),
              Text(
                'O boleto ser� gerado ap�s a confirma��o e enviado para seu email.',
                style: Get.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              AbelySpacer.small(),
              Text(
                'Prazo de vencimento: 3 dias',
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCamposClinica() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Pagar na Cl�nica'),
        AbelySpacer.small(),
        AbelyCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(
                FluentIcons.building_24_regular,
                size: 48,
                color: Get.theme.colorScheme.primary,
              ),
              AbelySpacer.medium(),
              Text(
                'Voc� poder� realizar o pagamento diretamente na cl�nica no dia da consulta.',
                style: Get.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              AbelySpacer.small(),
              Text(
                'Formas aceitas: Dinheiro, Cart�o, Pix',
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBotoes(BuildContext context, PagamentoController controller) {
    return Obx(() => Column(
      children: [
        AbelyButton.primary(
          text: 'Confirmar Pagamento',
          onPressed: controller.carregando.value
              ? null
              : () => _aoConfirmar(context, controller),
          isLoading: controller.carregando.value,
          fullWidth: true,
        ),
        AbelySpacer.small(),
        AbelyButton.text(
          text: 'Cancelar',
          onPressed: controller.carregando.value
              ? null
              : () => Get.back(),
        ),
      ],
    ));
  }

  Future<void> _aoConfirmar(BuildContext context, PagamentoController controller) async {
    final sucesso = await controller.confirmar_pagamento();

    if (!sucesso) {
      AbelySnackbar.warning('Preencha todos os campos obrigatórios');
      return;
    }

    // Navegar para tela de sucesso passando dados via arguments
    Get.off(
      () => const SucessoPagamentoView(),
      arguments: controller.agendamento.value,
    );
  }
}
