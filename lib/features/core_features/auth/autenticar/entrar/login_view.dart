import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/loading_widget.dart';
import 'package:abely/core/widgets/inputs/textfield_widget.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/buttons/socialbutton_widget.dart';
import 'package:abely/core/widgets/navigation/switchmode_widget.dart';
import 'package:abely/core/widgets/linktext_widget.dart';
import 'package:abely/core/widgets/dialogs/bottomsheet_widget.dart';
import 'login_controller.dart';

/// Tela de login/signup do aplicativo.
///
/// Permite alternar entre modo Login e SignUp através de um switch.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      body: Obx(() {
        if (controller.carregando) {
          return AbelyLoading.fullScreen();
        }

        return CustomScrollView(
          slivers: [
            // header com logo (colapsa ao fazer scroll)
            SliverAppBar(
              expandedHeight: 150,
              floating: false,
              pinned: false,
              backgroundColor: AppColors.primary,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(AppRadius.large),
                      bottomRight: Radius.circular(AppRadius.large),
                    ),
                  ),
                  child: SafeArea(
                    bottom: false,
                    child: Center(
                      child: SvgPicture.asset(
                        'lib/assets/images/logo/abely-logo.svg',
                        width: 65,
                        height: 65,
                        colorFilter: const ColorFilter.mode(
                          AppColors.neutralWhite,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppRadius.large),
                  bottomRight: Radius.circular(AppRadius.large),
                ),
              ),
            ),
            
            // conteúdo scrollável
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(height: AppSpacing.lg),
                  
                  // switch mode (fixo, não colapsa)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: Obx(() => AbelySwitchMode(
                      options: const ['Entrar', 'Cadastrar-se'],
                      selectedIndex: controller.modoAtual.value,
                      onChanged: (index) => controller.alternarModo(index),
                    )),
                  ),
                  
                  SizedBox(height: AppSpacing.lg),
                  
                  // formulário
                  Padding(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Form(
                      key: controller.formKey,
                      child: controller.modoAtual.value == 0
                          ? _buildLoginForm(controller)
                          : _buildSignupForm(controller),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  /// Formulário de Login
  Widget _buildLoginForm(LoginController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Entre na sua conta',
          style: Get.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.sm),
        
        Text(
          'Leve sua saúde a outro nível - Faça login para continuar',
          style: Get.textTheme.bodyLarge?.copyWith(
            color: AppColors.neutralMuted,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.xl),
        
        AbelyTextField.email(
          label: 'Email',
          hint: 'Digite seu email',
          controller: controller.emailLoginController,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Email é obrigatório';
            }
            if (!GetUtils.isEmail(value)) {
              return 'Email inválido';
            }
            return null;
          },
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelyButton.primary(
          text: 'Enviar código de login',
          onPressed: () => controller.aoSubmeterLogin(),
          fullWidth: true,
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.borderLine)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                'Ou',
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutralMuted,
                ),
              ),
            ),
            Expanded(child: Divider(color: AppColors.borderLine)),
          ],
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelySocialButton.google(
          onPressed: () => controller.loginComGoogle(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.apple(
          onPressed: () => controller.loginComApple(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.instagram(
          onPressed: () => controller.loginComInstagram(),
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Ainda não possui uma conta? ',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.neutralMuted,
              ),
            ),
            AbelyLinkText(
              text: 'Cadastre-se',
              onTap: () => controller.alternarModo(1),
            ),
          ],
        ),
      ],
    );
  }

  /// Formulário de SignUp
  Widget _buildSignupForm(LoginController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Crie na sua conta',
          style: Get.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.sm),
        
        Text(
          'Crie sua conta para ter acesso a todos os benefícios de fazer parte do Abely',
          style: Get.textTheme.bodyLarge?.copyWith(
            color: AppColors.neutralMuted,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.xl),
        
        AbelyTextField(
          label: 'Nome completo',
          hint: 'Digite seu nome completo',
          controller: controller.nomeCompletoController,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Nome completo é obrigatório';
            }
            return null;
          },
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelyTextField.email(
          label: 'Endereço de email',
          hint: 'Digite seu email',
          controller: controller.emailSignupController,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Email é obrigatório';
            }
            if (!GetUtils.isEmail(value)) {
              return 'Email inválido';
            }
            return null;
          },
        ),
        
        SizedBox(height: AppSpacing.md),
        
        // seletor de código de país será adicionado quando integrarmos um package especializado
        // aguardando definição de quais países suportar além do Brasil
        AbelyTextField.phone(
          label: 'Número de telefone',
          hint: '(12) 34567-8901',
          controller: controller.telefoneController,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Telefone é obrigatório';
            }
            return null;
          },
        ),
        
        SizedBox(height: AppSpacing.md),
        
        // validação de idade mínima será implementada no controller quando definirmos regras de negócio
        // pendente: definir se idade mínima é 16 ou 18 anos conforme legislação
        Builder(
          builder: (context) => GestureDetector(
            onTap: () => _selecionarDataNascimento(context, controller),
            child: AbsorbPointer(
              child: AbelyTextField.date(
                label: 'Data de nascimento',
                hint: 'Selecione sua data de nascimento',
                controller: controller.dataNascimentoController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Data de nascimento é obrigatória';
                  }
                  return null;
                },
              ),
            ),
          ),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        // integração com Google Maps API será feita quando tivermos chave de API configurada
        // por enquanto campo de texto livre até definirmos provider de geolocalização
        AbelyTextField(
          label: 'Endereço',
          hint: 'Digite seu endereço',
          controller: controller.enderecoController,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Endereço é obrigatório';
            }
            return null;
          },
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelyButton.primary(
          text: 'Cadastrar-se',
          onPressed: () => controller.aoSubmeterSignup(),
          fullWidth: true,
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          children: [
            Expanded(child: Divider(color: AppColors.borderLine)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(
                'Ou',
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutralMuted,
                ),
              ),
            ),
            Expanded(child: Divider(color: AppColors.borderLine)),
          ],
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        AbelySocialButton.google(
          onPressed: () => controller.loginComGoogle(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.apple(
          onPressed: () => controller.loginComApple(),
        ),
        
        SizedBox(height: AppSpacing.md),
        
        AbelySocialButton.instagram(
          onPressed: () => controller.loginComInstagram(),
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Já possui uma conta? ',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.neutralMuted,
              ),
            ),
            AbelyLinkText(
              text: 'Fazer Login',
              onTap: () => controller.alternarModo(0),
            ),
          ],
        ),
      ],
    );
  }

  /// Abre bottom sheet para seleção de data de nascimento
  Future<void> _selecionarDataNascimento(
    BuildContext context,
    LoginController controller,
  ) async {
    final dataAtual = DateTime.now();
    final dataInicial = controller.dataNascimentoController.text.isNotEmpty
        ? DateFormat('dd/MM/yyyy').parse(controller.dataNascimentoController.text)
        : DateTime(dataAtual.year - 25, dataAtual.month, dataAtual.day);

    DateTime? dataSelecionada = dataInicial;

    await AbelyBottomSheet.simple(
      context: context,
      title: 'Selecione sua data de nascimento',
      height: 400,
      child: Column(
        children: [
          Expanded(
            child: CalendarDatePicker(
              initialDate: dataInicial,
              firstDate: DateTime(1900),
              lastDate: dataAtual,
              onDateChanged: (data) {
                dataSelecionada = data;
              },
            ),
          ),
          SizedBox(height: AppSpacing.md),
          AbelyButton.primary(
            text: 'Confirmar',
            onPressed: () {
              if (dataSelecionada != null) {
                controller.dataNascimentoController.text =
                    DateFormat('dd/MM/yyyy').format(dataSelecionada!);
              }
              Navigator.of(context).pop();
            },
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}
