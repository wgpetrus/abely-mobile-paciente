import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:abely/core/helpers/logger.dart';
import 'package:abely/features/core_features/auth/helpers/auth_repository.dart';
import 'package:abely/features/core_features/auth/selecionaridioma/selecionar_idioma_view.dart';
import 'package:abely/features/core_features/auth/autenticar/entrar/login_view.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de wrapper (checkpoint inicial).
///
/// Verifica o estado do usuário e navega para a rota apropriada:
/// - Idioma não configurado -> navega para SelectLanguage
/// - Não autenticado -> navega para Login (ou Home se DEV_MODE=true)
/// - Perfil incompleto -> navega para Setup
/// - Tudo completo -> navega para Home
class WrapperController extends GetxController {
  final _authRepository = AuthRepository();
  
  // GetStorage usado temporariamente para persistência de idioma
  // decisão pendente: migrar para SharedPreferences (package aprovado) ou manter GetStorage por performance
  final _storage = GetStorage();
  
  /// Verifica se está em modo de desenvolvimento
  bool get _modo_desenvolvimento {
    final dev_mode = dotenv.env['DEV_MODE']?.toLowerCase();
    return dev_mode == 'true';
  }
  @override
  void onInit() {
    super.onInit();
    _verificar_estado_usuario();
  }

  /// Verifica o estado do usuário e navega para a rota apropriada
  Future<void> _verificar_estado_usuario() async {
    await Future.delayed(const Duration(seconds: 2));

    // Modo de desenvolvimento: pula autenticação
    if (_modo_desenvolvimento) {
      Logger.aviso(
        '[WrapperController] modo de desenvolvimento ativo — '
        'pulando verificação de autenticação',
      );
      Get.offAll(() => const HomeView());
      return;
    }

    final idioma_configurado = await _verificar_idioma_configurado();
    if (!idioma_configurado) {
      Get.off(() => const SelectLanguageView());
      return;
    }

    final autenticado = await _verificar_autenticacao();
    if (!autenticado) {
      Get.offAll(() => const LoginView());
      return;
    }

    final perfil_completo = await _verificar_perfil_completo();
    if (!perfil_completo) {
      // Setup ainda não implementado, navegando direto para Home
      // quando implementar, descomentar linha abaixo
      // Get.offAll(() => const SetupView());
      Get.offAll(() => const HomeView());
      return;
    }

    Get.offAll(() => const HomeView());
  }

  /// Verifica se idioma já configurado
  /// Retorna true se já configurou, false caso contrário
  Future<bool> _verificar_idioma_configurado() async {
    // persistência de idioma ainda não implementada
    // quando implementar, adicionar: _storage.read('idioma_configurado') ?? false
    final configurado = false;
    return configurado;
  }

  /// Verifica se usuário está autenticado via Amplify
  Future<bool> _verificar_autenticacao() async {
    return await _authRepository.esta_autenticado();
  }

  /// Verifica se perfil do usuário está completo
  Future<bool> _verificar_perfil_completo() async {
    // backend ainda não implementou endpoint de verificação de perfil
    // quando implementar, consultar Firestore/API para verificar campos obrigatórios
    // campos a verificar: nome, telefone, data_nascimento, endereco, documento
    return true;
  }
}
