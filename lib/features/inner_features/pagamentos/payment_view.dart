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
import 'package:abely/core/helpers/snackbar_service.dart';
import 'payment_controller.dart';
import 'success/paymentsuccess_view.dart';

/// Tela de seleção de método de pagamento e processamento.
class PaymentView extends StatelessWidget {
  final Map<String, dynamic>? agendamento;

  const PaymentView({super.key, this.agendamento});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentController());
    
    // Definir dados do agendamento se fornecidos
    if (agendamento != null) {
      controller.definirAgendamento(agendamento!);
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

  Widget _buildResumoAgendamento(PaymentController controller) {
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
              const SizedBox(width: 12),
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
                    '${agend['data']} às ${agend['hora']}',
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

  Widget _buildSelecaoMetodoPagamento(PaymentController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Forma de Pagamento'),
        AbelySpacer.small(),
        _buildMetodoPagamentoOption(controller, 'Pix', FluentIcons.payment_24_regular),
        _buildMetodoPagamentoOption(controller, 'Cartão de crédito', FluentIcons.payment_24_regular),
        _buildMetodoPagamentoOption(controller, 'Cartão de débito', FluentIcons.payment_24_regular),
        _buildMetodoPagamentoOption(controller, 'Boleto', FluentIcons.scan_24_regular),
        _buildMetodoPagamentoOption(controller, 'Pagar na clínica', FluentIcons.building_24_regular),
      ],
    );
  }

  Widget _buildMetodoPagamentoOption(
    PaymentController controller,
    String metodo,
    IconData icon,
  ) {
    return Obx(() => AbelyRadio<String>(
      label: metodo,
      value: metodo,
      groupValue: controller.formaPagamentoSelecionada.value,
      onChanged: (valor) {
        controller.formaPagamentoSelecionada.value = valor;
      },
    ));
  }

  Widget _buildCamposEspecificos(PaymentController controller) {
    return Obx(() {
      final metodo = controller.formaPagamentoSelecionada.value;

      if (metodo == null) {
        return const SizedBox.shrink();
      }

      if (metodo == 'Pix') {
        return _buildCamposPix(controller);
      } else if (metodo == 'Cartão de crédito' || metodo == 'Cartão de débito') {
        return _buildCamposCartao(controller);
      } else if (metodo == 'Boleto') {
        return _buildCamposBoleto();
      } else if (metodo == 'Pagar na clínica') {
        return _buildCamposClinica();
      }

      return const SizedBox.shrink();
    });
  }

  Widget _buildCamposPix(PaymentController controller) {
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
                'Ou copie o código Pix Copia e Cola',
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
                    const SizedBox(width: 8),
                    AbelyIconButton.outlined(
                      icon: FluentIcons.copy_24_regular,
                      onPressed: () {
                        SnackbarService.success('Código Pix copiado!');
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

  Widget _buildCamposCartao(PaymentController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AbelyTitle(text: 'Dados do Cartão'),
        AbelySpacer.small(),
        AbelyTextField(
          label: 'Número do Cartão',
          hint: '0000 0000 0000 0000',
          controller: controller.numeroCartaoController,
          keyboardType: TextInputType.number,
          inputFormatters: [DefaultFormatters.creditCard],
        ),
        AbelySpacer.medium(),
        AbelyTextField(
          label: 'Nome no Cartão',
          hint: 'Como está impresso no cartão',
          controller: controller.nomeCartaoController,
          keyboardType: TextInputType.name,
        ),
        AbelySpacer.medium(),
        Row(
          children: [
            Expanded(
              child: AbelyTextField(
                label: 'Validade',
                hint: 'MM/AA',
                controller: controller.validadeController,
                keyboardType: TextInputType.number,
                inputFormatters: [DefaultFormatters.cardExpiry],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AbelyTextField(
                label: 'CVV',
                hint: '000',
                controller: controller.cvvController,
                keyboardType: TextInputType.number,
                inputFormatters: [DefaultFormatters.cardCvv],
              ),
            ),
          ],
        ),
        AbelySpacer.medium(),
        Obx(() => AbelyCheckbox(
          label: 'Salvar cartão para próximas compras',
          value: controller.salvarCartao.value,
          onChanged: (valor) {
            controller.salvarCartao.value = valor ?? false;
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
                'O boleto será gerado após a confirmação e enviado para seu email.',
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
        AbelyTitle(text: 'Pagar na Clínica'),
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
                'Você poderá realizar o pagamento diretamente na clínica no dia da consulta.',
                style: Get.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              AbelySpacer.small(),
              Text(
                'Formas aceitas: Dinheiro, Cartão, Pix',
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

  Widget _buildBotoes(BuildContext context, PaymentController controller) {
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

  Future<void> _aoConfirmar(BuildContext context, PaymentController controller) async {
    final sucesso = await controller.confirmarPagamento();

    if (!sucesso) {
      SnackbarService.warning('Preencha todos os campos obrigatórios');
      return;
    }

    // Navegar para tela de sucesso passando dados via arguments
    Get.off(
      () => const PaymentSuccessView(),
      arguments: controller.agendamento.value,
    );
  }
}
