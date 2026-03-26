import 'package:get/get.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Controller para o bottom sheet de verificação OTP.
///
/// Gerencia o estado do código OTP, contador de reenvio e validação.
class OtpController extends GetxController {
  final String email;
  final modoAtual = 0.obs;
  final otpCode = ''.obs;
  final resendCounter = 29.obs;
  final canResend = false.obs;

  OtpController({required this.email});

  @override
  void onInit() {
    super.onInit();
    _startResendTimer();
  }

  void _startResendTimer() {
    // TODO: Implementar contador progressivo de reenvio
    // Lógica futura: primeiro envio 30s, primeiro reenvio 90s, segundo reenvio 120s
    canResend.value = false;
    resendCounter.value = 29;
    
    Future.delayed(const Duration(seconds: 29), () {
      canResend.value = true;
    });
  }

  void reenviarCodigo() {
    if (!canResend.value) return;
    // TODO: Integrar com backend para reenviar código OTP
    _startResendTimer();
  }

  Future<void> verificarCodigo() async {
    if (otpCode.value.length < 5) {
      // TODO: Mostrar erro de código incompleto
      return;
    }

    // TODO: Integrar com backend para validar código OTP
    // Após validação: verificar estado do perfil e navegar (Setup ou Home)
    
    await Future.delayed(const Duration(seconds: 1));
    Get.offAll(() => const HomeView());
  }
}
