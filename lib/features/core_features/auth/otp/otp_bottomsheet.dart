import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/buttons/button_widget.dart';
import 'package:abely/features/core_features/auth/otp/otp_controller.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Bottom Sheet de verificação OTP para teste de UI
class OtpBottomSheet {
  /// Exibe o bottom sheet de OTP
  static Future<void> show({
    required BuildContext context,
    required String email,
    required int current_mode,
  }) async {
    final controller = Get.put(OtpController(email: email));
    controller.current_mode.value = current_mode;

    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Get.theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadius.large),
            topRight: Radius.circular(AppRadius.large),
          ),
        ),
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.neutralMuted.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            
            AbelySpacer.large(),
            
            Text(
              'Preencha o código',
              style: Get.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            
            AbelySpacer.small(),
            
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: 'Digite o código que enviamos para seu email ',
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutralMuted,
                ),
                children: [
                  TextSpan(
                    text: email,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            
            AbelySpacer.xlarge(),
            
            _buildPinput(controller),
            
            AbelySpacer.large(),
            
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
                        text: controller.can_resend.value
                            ? 'Reenviar'
                            : 'Reenviar em ${controller.resendcounter.value}s',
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
            
            AbelySpacer.xlarge(),
            
            Obx(
              () => AbelyButton.primary(
                text: controller.current_mode.value == 0 ? 'Entrar' : 'Cadastrar-se',
                onPressed: () {
                  controller.verificarCodigo();
                  Navigator.of(context).pop();
                },
                fullWidth: true,
              ),
            ),
            
            AbelySpacer.medium(),
          ],
        ),
      ),
    );
  }

  /// Campo Pinput (5 dígitos separados) - largura total
  static Widget _buildPinput(OtpController controller) {
    final defaultpin_theme = PinTheme(
      width: 64,
      height: 64,
      textStyle: Get.textTheme.headlineMedium?.copyWith(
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

    final focusedpin_theme = defaultpin_theme.copyWith(
      decoration: defaultpin_theme.decoration?.copyWith(
        border: Border.all(
          color: AppColors.primary,
          width: 2,
        ),
      ),
    );

    final submittedpin_theme = defaultpin_theme.copyWith(
      decoration: defaultpin_theme.decoration?.copyWith(
        color: Get.isDarkMode
            ? AppColors.primary900.withValues(alpha: 0.2)
            : AppColors.primary50,
        border: Border.all(
          color: AppColors.primary,
          width: 1,
        ),
      ),
    );

    return Pinput(
      length: 5,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      defaultPinTheme: defaultpin_theme,
      focusedPinTheme: focusedpin_theme,
      submittedPinTheme: submittedpin_theme,
      showCursor: true,
      onChanged: (value) {
        controller.otpcode.value = value;
      },
      onCompleted: (value) {
        controller.otpcode.value = value;
      },
    );
  }
}



