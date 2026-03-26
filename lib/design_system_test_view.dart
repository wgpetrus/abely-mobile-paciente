import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/controllers/theme_controller.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/buttons/iconbutton_widget.dart';
import 'package:abely/core/widgets/buttons/buttongroup_widget.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/linktext_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/inputs/textarea_widget.dart';
import 'package:abely/core/widgets/inputs/searchbar_widget.dart';
import 'package:abely/core/widgets/inputs/rangeslider_widget.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/core/widgets/dialogs/dialog_widget.dart';
import 'package:abely/core/widgets/tooltip_widget.dart';
import 'package:abely/core/widgets/pagination_widget.dart';
import 'package:abely/core/widgets/navigation/tabbar_widget.dart';
import 'package:abely/core/widgets/scaffold/progress_widget.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

/// View de teste para validação visual de TODOS os componentes do Design System.
///
/// IMPORTANTE:
/// - Criada no início, antes de implementar componentes
/// - Ligada na main.dart desde o início
/// - Adicionar cada componente aqui conforme for implementando
/// - Manter ligada durante TODO o desenvolvimento
/// - Remover apenas após validação final completa
class DesignSystemTestView extends StatefulWidget {
  const DesignSystemTestView({super.key});

  @override
  State<DesignSystemTestView> createState() => _DesignSystemTestViewState();
}

class _DesignSystemTestViewState extends State<DesignSystemTestView> {
  int selectedButtonGroupIndex = 0;
  int selectedTabIndex = 0;
  int currentStepSimple = 2;

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: const Text('Design System - Teste Visual'),
          actions: [
            IconButton(
              icon: Icon(themeController.isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: () => themeController.toggleTheme(),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _buildSection('Botões', [
            AbelyButton.primary(
              text: 'Primary',
              onPressed: () {},
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.secondary(
              text: 'Secondary',
              onPressed: () {},
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.tertiary(
              text: 'Tertiary',
              onPressed: () {},
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Com ícone:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.icon(
              text: 'Primary',
              icon: Icons.add,
              onPressed: () {},
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.iconOutlined(
              text: 'Primary',
              icon: Icons.add,
              onPressed: () {},
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Estados:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.primary(
              text: 'Loading',
              isLoading: true,
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.primary(
              text: 'Disabled',
              isDisabled: true,
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.primary(
              text: 'Full Width',
              onPressed: () {},
              fullWidth: true,
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Icon Buttons:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                AbelyIconButton(
                  icon: FluentIcons.heart_24_filled,
                  onPressed: () {},
                ),
                SizedBox(width: AppSpacing.sm),
                AbelyIconButton(
                  icon: FluentIcons.heart_24_regular,
                  onPressed: () {},
                ),
                SizedBox(width: AppSpacing.sm),
                AbelyIconButton(
                  icon: FluentIcons.options_24_regular,
                  onPressed: () {},
                ),
                SizedBox(width: AppSpacing.sm),
                AbelyIconButton(
                  icon: FluentIcons.heart_24_filled,
                  onPressed: null, // disabled
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Button Group:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyButtonGroup(
              items: ['Diário', 'Semanal', 'Mensal'],
              selectedIndex: selectedButtonGroupIndex,
              onChanged: (index) {
                setState(() {
                  selectedButtonGroupIndex = index;
                });
              },
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyButtonGroup(
              items: ['Opção 1', 'Opção 2', 'Opção 3', 'Opção 4', 'Opção 5'],
              selectedIndex: 0,
              onChanged: (index) {},
            ),
          ]),

          _buildSection('Loadings', [
            const Text('Loading Geral (PumpingHeart):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyLoading.general(),
            SizedBox(height: AppSpacing.md),
            const Text('Loading Inline (menor):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyLoading.inline(),
            SizedBox(height: AppSpacing.md),
            const Text('Loading de Botão (FadingCircle):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            const Text('Ver no botão "Loading" na seção de Botões acima'),
            SizedBox(height: AppSpacing.md),
            ElevatedButton(
              onPressed: () {
                // Simular fullScreen loading
                Get.dialog(
                  AbelyLoading.fullScreen(),
                  barrierDismissible: false,
                );
                Future.delayed(const Duration(seconds: 2), () {
                  Get.back();
                });
              },
              child: const Text('Testar Loading Full Screen'),
            ),
          ]),

          _buildSection('Text Fields', [
            const Text('Link Text:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyLinkText(
              text: 'Esqueceu a senha?',
              onTap: () {
                Get.snackbar('Link', 'Link clicado!');
              },
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyLinkText(
              text: 'Criar uma conta',
              onTap: () {},
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyLinkText(
              text: 'Ver termos de uso',
              onTap: () {},
              style: Get.textTheme.bodySmall,
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Text Fields - Estados:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField(
              label: 'Nome',
              hint: 'Digite seu nome',
              helperText: 'Information text',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField(
              label: 'Nome Preenchido',
              controller: TextEditingController(text: 'João Silva'),
              helperText: 'Campo preenchido',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField(
              label: 'Campo com Erro',
              hint: 'Digite algo',
              controller: TextEditingController(text: 'Texto inválido'),
              validator: (value) => 'Este campo contém erro',
              helperText: 'Mensagem de erro aparece abaixo',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField(
              label: 'Campo Desabilitado',
              hint: 'Campo desabilitado',
              enabled: false,
              helperText: 'Este campo está desabilitado',
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Text Fields - Variações:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField.email(
              label: 'Email',
              helperText: 'Digite um email válido',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField.password(
              label: 'Senha',
              helperText: 'Mínimo 6 caracteres',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField.phone(
              label: 'Telefone',
              helperText: 'Formato: (##) #####-####',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField.cpf(
              label: 'CPF',
              helperText: 'Formato: ###.###.###-##',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextField.date(
              label: 'Data de Nascimento',
              helperText: 'Formato: ##/##/####',
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Search Field - Estados:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelySearchField(
              hint: 'Buscar médicos',
            ),
            SizedBox(height: AppSpacing.sm),
            AbelySearchField(
              hint: 'Buscar médicos',
              controller: TextEditingController(text: 'Cardiologista'),
            ),
            SizedBox(height: AppSpacing.sm),
            AbelySearchField(
              hint: 'Campo desabilitado',
              enabled: false,
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Text Area - Estados:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyTextArea(
              label: 'Observações',
              hint: 'Digite suas observações',
              helperText: 'Máximo 500 caracteres',
              maxLines: 4,
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextArea(
              label: 'Observações Preenchidas',
              controller: TextEditingController(text: 'Paciente apresentou melhora significativa após o tratamento. Recomenda-se continuar com a medicação por mais 30 dias.'),
              helperText: 'Campo preenchido',
              maxLines: 4,
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyTextArea(
              label: 'Campo Desabilitado',
              hint: 'Campo desabilitado',
              enabled: false,
              helperText: 'Este campo está desabilitado',
              maxLines: 4,
            ),
          ]),

          _buildSection('Snackbars', [
            const Text('Snackbars Simples:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Info',
                    onPressed: () => AbelySnackbar.info('Esta é uma mensagem informativa'),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Success',
                    onPressed: () => AbelySnackbar.success('Operação realizada com sucesso!'),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Warning',
                    onPressed: () => AbelySnackbar.warning('Atenção: verifique os dados'),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Error',
                    onPressed: () => AbelySnackbar.error('Erro ao processar solicitação'),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Snackbar com Botão:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.secondary(
              text: 'Error com Botão',
              onPressed: () => AbelySnackbar.errorWithButton(
                'Erro ao salvar perfil. Deseja tentar novamente?',
                buttonText: 'Tentar novamente',
                onAction: () {
                  AbelySnackbar.info('Tentando novamente...');
                },
              ),
              fullWidth: true,
            ),
          ]),

          _buildSection('Dialogs', [
            const Text('Variações de Dialog:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Confirmação',
                    onPressed: () => AbelyDialog.show(
                      context,
                      AbelyDialog.confirm(
                        title: 'Sair da conta',
                        message: 'Deseja realmente sair da sua conta?',
                        onConfirm: () => AbelySnackbar.success('Confirmado!'),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Alerta',
                    onPressed: () => AbelyDialog.show(
                      context,
                      AbelyDialog.alert(
                        message: 'Esta é uma mensagem de alerta importante',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Sucesso',
                    onPressed: () => AbelyDialog.show(
                      context,
                      AbelyDialog.success(
                        message: 'Operação realizada com sucesso!',
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AbelyButton.secondary(
                    text: 'Erro (Snackbar)',
                    onPressed: () => AbelySnackbar.error('Erro ao processar solicitação'),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            AbelyButton.secondary(
              text: 'Info com Link',
              onPressed: () => AbelyDialog.show(
                context,
                AbelyDialog.info(
                  title: 'Informações importantes',
                  message: 'Esta mensagem fornece mais detalhes sobre a funcionalidade.',
                  linkText: 'Saiba mais',
                  onLinkTap: () => AbelySnackbar.info('Link clicado!'),
                  onConfirm: () => AbelySnackbar.success('Próximo clicado!'),
                ),
              ),
              fullWidth: true,
            ),
          ]),

          _buildSection('Tooltips', [
            const Text('Tooltip Simples:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            Center(
              child: AbelyTooltip.simple(
                message: 'Tooltip label',
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            const Text('Tooltip com Título:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            Center(
              child: AbelyTooltip.withTitle(
                title: 'Tooltip title',
                message: 'Tooltip label',
                icon: FluentIcons.info_24_regular,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            const Text('Tooltip Grande (pode receber imagem):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            Center(
              child: AbelyTooltip.large(
                title: 'Tooltip title',
                message: 'Tooltip label',
                visualArea: Container(
                  color: AppColors.primary.withOpacity(0.2),
                  child: Center(
                    child: Text(
                      'Área para imagem',
                      style: Get.textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ]),

          _buildSection('Outros Componentes', [
            const Text('Range Slider:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            const Text('Faixa de preço (R\$ 0 - R\$ 1000):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyRangeSlider(
              min: 0,
              max: 1000,
              values: const RangeValues(200, 800),
              onChanged: (values) {
                // Atualizar valores
              },
              prefix: 'R\$ ',
              divisions: 20,
              showLabels: true,
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Sem labels:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyRangeSlider(
              min: 0,
              max: 100,
              values: const RangeValues(25, 75),
              onChanged: (values) {},
              showLabels: false,
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Com sufixo (km):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyRangeSlider(
              min: 0,
              max: 50,
              values: const RangeValues(10, 30),
              onChanged: (values) {},
              suffix: ' km',
              divisions: 10,
            ),
            SizedBox(height: AppSpacing.lg),
            const Text('Tabs:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyTabBar(
              tabs: const ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4', 'Tab 5'],
              currentIndex: selectedTabIndex,
              onTap: (index) {
                setState(() {
                  selectedTabIndex = index;
                });
              },
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Tabs com 3 itens:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyTabBar(
              tabs: const ['Todos', 'Ativos', 'Inativos'],
              currentIndex: 0,
              onTap: (index) {},
            ),
            SizedBox(height: AppSpacing.lg),
            const Text('Pagination:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyPagination(
              currentPage: 1,
              totalPages: 3,
              onPrevious: () => AbelySnackbar.info('Página anterior'),
              onNext: () => AbelySnackbar.info('Próxima página'),
              onPageTap: (index) => AbelySnackbar.info('Página ${index + 1}'),
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Primeira página (Back desabilitado):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyPagination(
              currentPage: 0,
              totalPages: 5,
              onPrevious: () {},
              onNext: () {},
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Última página (Next desabilitado):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyPagination(
              currentPage: 4,
              totalPages: 5,
              onPrevious: () {},
              onNext: () {},
            ),
            SizedBox(height: AppSpacing.lg),
            const Text('Steps / Progress Indicator:', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            const Text('Versão simples (apenas círculos):', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            AbelyProgressIndicator(
              currentStep: currentStepSimple,
              totalSteps: 5,
            ),
            SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: currentStepSimple > 1
                      ? () => setState(() => currentStepSimple--)
                      : null,
                  child: const Text('Anterior'),
                ),
                SizedBox(width: AppSpacing.sm),
                ElevatedButton(
                  onPressed: currentStepSimple < 5
                      ? () => setState(() => currentStepSimple++)
                      : null,
                  child: const Text('Próximo'),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            const Text('Componentes serão adicionados aqui conforme implementação'),
          ]),
        ],
      ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Get.textTheme.titleLarge),
        SizedBox(height: AppSpacing.md),
        ...children,
        SizedBox(height: AppSpacing.lg),
        const Divider(),
        SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}
