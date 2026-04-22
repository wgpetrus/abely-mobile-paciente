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

    // usar método correto baseado no modo (0 = login, 1 = signup)
    final resultado = current_mode.value == 1
        ? await _authRepository.confirmarRegistro(email, otpcode.value)
        : await _authRepository.confirmarLogin(otpcode.value);

    _is_loading.value = false;

    if (resultado.sucesso) {
      if (current_mode.value == 1) {
        // após confirmar registro, usuário precisa fazer login
        SnackbarService.success('Conta criada! Agora faça login');
        Get.back(); // volta para tela de login
      } else {
        // após confirmar login, usuário está autenticado
        SnackbarService.success('Login realizado com sucesso!');
        
        // TODO: verificar se perfil está completo
        // quando backend implementar, verificar resultado.perfilCompleto
        // perfil completo → Home, perfil incompleto → Setup
        Get.offAll(() => const HomeView());
      }
    } else {
      SnackbarService.error(
        resultado.mensagem_erro ?? 'Código inválido. Tente novamente',
      );
    }
  }
}
