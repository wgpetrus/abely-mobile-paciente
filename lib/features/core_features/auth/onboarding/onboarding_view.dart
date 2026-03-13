import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/media/image_widget.dart';
import 'package:abely/features/core_features/auth/onboarding/onboarding_controller.dart';

/// Tela de onboarding com 3 páginas introdutórias.
///
/// Apresenta o aplicativo ao usuário através de 3 telas com imagens,
/// títulos e descrições. Permite pular ou avançar pelas páginas.
class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Botão pular no topo
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: controller.pularOnboarding,
                    child: Text(
                      'Pular',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: Get.theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Conteúdo das páginas
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.mudarPagina,
                children: [
                  _buildPage(
                    image: 'https://via.placeholder.com/300x200/003C42/FFFFFF?text=Bem-vindo',
                    title: 'Bem-vindo ao Abely',
                    subtitle: 'Sua saúde em suas mãos. Agende consultas de forma rápida e prática.',
                  ),
                  _buildPage(
                    image: 'https://via.placeholder.com/300x200/00AED1/FFFFFF?text=Médicos',
                    title: 'Encontre Profissionais',
                    subtitle: 'Acesse uma rede de médicos qualificados e especializados.',
                  ),
                  _buildPage(
                    image: 'https://via.placeholder.com/300x200/003C42/FFFFFF?text=Histórico',
                    title: 'Acompanhe seu Histórico',
                    subtitle: 'Mantenha todas suas consultas e informações organizadas.',
                  ),
                ],
              ),
            ),

            // Indicadores de página
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: controller.paginaAtual.value == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: controller.paginaAtual.value == index
                        ? Get.theme.colorScheme.primary
                        : Get.theme.colorScheme.outline,
                  ),
                );
              }),
            )),

            AbelySpacer.large(),

            // Botão próxima
            Padding(
              padding: const EdgeInsets.all(12),
              child: Obx(() => AbelyButton.primary(
                text: controller.paginaAtual.value == 2 ? 'Começar' : 'Próxima',
                onPressed: controller.proximaPagina,
                fullWidth: true,
              )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage({
    required String image,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Imagem
          AbelyImage(
            imageUrl: image,
            width: 300,
            height: 200,
            borderRadius: 12,
          ),

          AbelySpacer.xlarge(),

          // Título
          Text(
            title,
            style: Get.textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),

          AbelySpacer.medium(),

          // Subtítulo
          Text(
            subtitle,
            style: Get.textTheme.bodyLarge?.copyWith(
              color: Get.theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}