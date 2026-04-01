import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/lists/languageselector_widget.dart';
import 'selecionar_idioma_controller.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Tela de seleção de idioma (primeira vez no app).
///
/// Permite ao usuário escolher o idioma preferido entre
/// Português, Inglês e Espanhol.
class SelectLanguageView extends StatelessWidget {
  const SelectLanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SelectLanguageController());

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AbelySpacer.xlarge(),
              
              // título
              Text(
                'Escolha sua linguagem',
                textAlign: TextAlign.center,
                style: Get.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutralLoud,
                ),
              ),
              
              AbelySpacer.small(),
              
              // subtítulo
              Text(
                'Você poderá alterar o idioma posteriormente nas configurações.',
                textAlign: TextAlign.center,
                style: Get.textTheme.bodyLarge?.copyWith(
                  color: AppColors.neutralMuted,
                ),
              ),
              
              AbelySpacer.xlarge(),
              
              // lista de idiomas
              Obx(() => Column(
                children: List.generate(
                  controller.idiomas.length,
                  (index) {
                    final idioma = controller.idiomas[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: AppSpacing.md),
                      child: AbelyLanguageSelector(
                        language: idioma['nome'] as String,
                        nativeName: idioma['nomeNativo'] as String,
                        flagPath: idioma['flag'] as String,
                        isSelected: controller.idioma_selecionado.value == index,
                        onTap: () => controller.selecionar_idioma(index),
                      ),
                    );
                  },
                ),
              )),
              
              const Spacer(),
              
              // botão próximo
              AbelyButton.primary(
                text: 'Próximo',
                onPressed: () => controller.confirmar_idioma(),
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
