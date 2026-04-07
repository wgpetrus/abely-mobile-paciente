import 'package:get/get.dart';
import 'package:abely/core/helpers/snackbar_service.dart';
import 'package:abely/features/core_features/auth/helpers/auth_repository.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Controller para o bottom sheet de verificação OTP.
///
/// Gerencia o estado do código OTP, contador de reenvio e validação.
class OtpController extends GetxController {
  final _authRepository = AuthRepository();
  
  final String email;
  final current_mode = 0.obs;
  final otpcode = ''.obs;
  final resendcounter = 29.obs;
  final can_resend = false.obs;
  final _is_loading = false.obs;
  OtpController({required this.email});

  @override
  void onInit() {
    super.onInit();
    _startResendTimer();
  }

  void _startResendTimer() {
    // contador fixo de 30s por enquanto
    // backend ainda não implementou lógica de tempo progressivo (30s → 90s → 120s)
    can_resend.value = false;
    resendcounter.value = 29;
    
    Future.delayed(const Duration(seconds: 29), () {
      can_resend.value = true;
    });
  }

  void reenviarCodigo() {
    if (!can_resend.value) return;
    
    // backend ainda não implementou endpoint de reenvio de código
    // quando implementar, chamar _authRepository.reenviarCodigo(email)
    
    SnackbarService.info('Código reenviado para seu email');
    _startResendTimer();
  }

  /// Verifica o código OTP informado pelo usuário
  Future<void> verificarCodigo() async {
    if (otpcode.value.length < 5) {
      SnackbarService.error('Código incompleto. Digite os 5 dígitos');
      return;
    }

    _is_loading.value = true;

    final resultado = await _authRepository.confirmarCodigo(
      email,
      otpcode.value,
    );

    _is_loading.value = false;

    if (resultado.sucesso) {
      SnackbarService.success('Código verificado com sucesso!');
      
      // backend ainda não retorna informação se perfil está completo
      // quando implementar, verificar resultado.perfilCompleto para decidir navegação
      // perfil completo → Home, perfil incompleto → Setup
      Get.offAll(() => const HomeView());
    } else {
      SnackbarService.error(
        resultado.mensagem_erro ?? 'Código inválido. Tente novamente',
      );
    }
  }
}
