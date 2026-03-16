import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:abely/core/widgets/scaffold/title_widget.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Tela de confirmação de avaliação enviada com sucesso.
///
/// Exibe feedback positivo após envio da avaliação e oferece
/// navegação de volta para o início.
class RatingSuccessView extends StatelessWidget {
  const RatingSuccessView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AbelySpacer.xlarge(),
              AbelySpacer.xlarge(),
              AbelySpacer.large(),

              // Ícone grande de sucesso
              Icon(
                FontAwesomeIcons.circleCheck,
                size: 80,
                color: Get.theme.colorScheme.primary,
              ),

              AbelySpacer.large(),

              // Título
              AbelyTitle(
                text: 'Avaliação Enviada!',
                alignment: TextAlign.center,
              ),

              AbelySpacer.medium(),

              // Texto descritivo
              Text(
                'Obrigado por compartilhar sua experiência! '
                'Sua avaliação ajuda outros pacientes a encontrarem '
                'os melhores profissionais.',
                textAlign: TextAlign.center,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: Get.theme.colorScheme.onBackground.withOpacity(0.7),
                ),
              ),

              AbelySpacer.xlarge(),
              AbelySpacer.xlarge(),

              // Botão Voltar para Início
              AbelyButton.primary(
                text: 'Voltar para Início',
                onPressed: () => Get.offAll(
                  () => const HomeView(),
                  arguments: {'indiceInicial': 0},
                ),
                fullWidth: true,
              ),

              AbelySpacer.large(),
            ],
          ),
        ),
      ),
    );
  }
}
