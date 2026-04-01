import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/core/widgets/navigation/switchmode_widget.dart';
import 'package:abely/features/core_features/auth/autenticar/otp/otp_controller.dart';

/// Tela de verificação OTP
class OtpView extends StatelessWidget {
  final String email;

  const OtpView({
    super.key,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController(email: email));

    return Scaffold(
      body: Column(
        children: [
          // header com logo
          _buildHeader(),
          
          SizedBox(height: AppSpacing.lg),
          
          // switch mode
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Obx(() => AbelySwitchMode(
              options: const ['Entrar', 'Cadastrar-se'],
              selectedIndex: controller.modo_atual.value,
              onChanged: (index) => controller.modo_atual.value = index,
            )),
          ),
          
          SizedBox(height: AppSpacing.lg),
          
          // conteúdo scrollável
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: _buildOtpForm(controller),
            ),
          ),
        ],
      ),
    );
  }

  /// Header com logo
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 200,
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
    );
  }

  /// Formulário de OTP
  Widget _buildOtpForm(OtpController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // título
        Text(
          'Preencha o código',
          style: Get.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.neutralLoud,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.sm),
        
        // subtítulo
        Text(
          'Digite o código que enviamos para seu email $email',
          style: Get.textTheme.bodyLarge?.copyWith(
            color: AppColors.neutralMuted,
          ),
          textAlign: TextAlign.center,
        ),
        
        SizedBox(height: AppSpacing.xl),
        
        // label "Código *" com asterisco vermelho
        RichText(
          text: TextSpan(
            text: 'Código ',
            style: Get.textTheme.labelLarge?.copyWith(
              color: Get.isDarkMode
                  ? AppColors.neutralWhite
                  : AppColors.neutralLoud,
            ),
            children: const [
              TextSpan(
                text: '*',
                style: TextStyle(
                  color: AppColors.error,
                ),
              ),
            ],
          ),
        ),
        
        SizedBox(height: AppSpacing.sm),
        
        // campo Pinput (5 dígitos)
        _buildPinput(controller),
        
        SizedBox(height: AppSpacing.xl),
        
        // botão "Entrar" ou "Cadastrar-se"
        Obx(
          () => AbelyButton.primary(
            text: controller.modo_atual.value == 0 ? 'Entrar' : 'Cadastrar-se',
            onPressed: controller.verificar_codigo,
            fullWidth: true,
          ),
        ),
        
        SizedBox(height: AppSpacing.lg),
        
        // link de reenvio com contador
        Center(
          child: Obx(
            () => RichText(
              text: TextSpan(
                text: 'Não recebeu o código? ',
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutralMuted,
                ),
                children: [
                  TextSpan(
                    text: controller.pode_reenviar.value
                        ? 'Reenviar'
                        : 'Reenviar em ${controller.resend_counter.value}s',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Campo Pinput (5 dígitos separados) - largura total
  Widget _buildPinput(OtpController controller) {
    final default_pin_theme = PinTheme(
      width: 64,
      height: 64,
      textStyle: Get.textTheme.headlineMedium?.copyWith(
        color: AppColors.neutralLoud,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: Get.isDarkMode
            ? AppColors.surfaceDark
            : AppColors.backgroundWhite,
        border: Border.all(
          color: AppColors.borderLine,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
    );

    final focused_pin_theme = default_pin_theme.copyWith(
      decoration: default_pin_theme.decoration?.copyWith(
        border: Border.all(
          color: AppColors.primary,
          width: 2,
        ),
      ),
    );

    final submitted_pin_theme = default_pin_theme.copyWith(
      decoration: default_pin_theme.decoration?.copyWith(
        color: AppColors.primary50,
        border: Border.all(
          color: AppColors.primary,
          width: 1,
        ),
      ),
    );

    return Pinput(
      length: 5,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      defaultPinTheme: default_pin_theme,
      focusedPinTheme: focused_pin_theme,
      submittedPinTheme: submitted_pin_theme,
      showCursor: true,
      onChanged: (value) {
        controller.otp_code.value = value;
      },
      onCompleted: (value) {
        controller.otp_code.value = value;
      },
    );
  }
}



