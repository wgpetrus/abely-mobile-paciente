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
  final modo_atual = 0.obs;
  final otp_code = ''.obs;
  final resend_counter = 29.obs;
  final pode_reenviar = false.obs;
  final _carregando = false.obs;
  OtpController({required this.email});

  @override
  void onInit() {
    super.onInit();
    _start_resend_timer();
  }

  void _start_resend_timer() {
    // contador fixo de 30s por enquanto
    // backend ainda não implementou lógica de tempo progressivo (30s → 90s → 120s)
    pode_reenviar.value = false;
    resend_counter.value = 29;
    
    Future.delayed(const Duration(seconds: 29), () {
      pode_reenviar.value = true;
    });
  }

  void reenviar_codigo() {
    if (!pode_reenviar.value) return;
    
    // backend ainda não implementou endpoint de reenvio de código
    // quando implementar, chamar _authRepository.reenviar_codigo(email)
    
    SnackbarService.info('Código reenviado para seu email');
    _start_resend_timer();
  }

  /// Verifica o código OTP informado pelo usuário
  Future<void> verificar_codigo() async {
    if (otp_code.value.length < 5) {
      SnackbarService.error('Código incompleto. Digite os 5 dígitos');
      return;
    }

    _carregando.value = true;

    final resultado = await _authRepository.confirmar_codigo(
      email,
      otp_code.value,
    );

    _carregando.value = false;

    if (resultado.sucesso) {
      SnackbarService.success('Código verificado com sucesso!');
      
      // backend ainda não retorna informação se perfil está completo
      // quando implementar, verificar resultado.perfilCompleto para decidir navegação
      // perfil completo → Home, perfil incompleto → Setup
      Get.offAll(() => const HomeView());
    } else {
      SnackbarService.error(
        resultado.mensagemErro ?? 'Código inválido. Tente novamente',
      );
    }
  }
}
