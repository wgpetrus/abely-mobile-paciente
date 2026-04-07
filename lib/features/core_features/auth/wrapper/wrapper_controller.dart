import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:abely/core/helpers/logger.dart';
import 'package:abely/core/helpers/preferences_helper.dart';
import 'package:abely/features/core_features/auth/helpers/auth_repository.dart';
import 'package:abely/core/idioma/idioma_view.dart';
import 'package:abely/features/core_features/auth/login/login_view.dart';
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
  
  /// Verifica se está em modo de desenvolvimento
  bool get _is_dev_mode {
    final modo_dev = dotenv.env['DEV_MODE']?.toLowerCase();
    return modo_dev == 'true';
  }
  @override
  void onInit() {
    super.onInit();
    _verificarEstadoUsuario();
  }

  /// Verifica o estado do usuário e navega para a rota apropriada
  Future<void> _verificarEstadoUsuario() async {
    await Future.delayed(const Duration(seconds: 2));

    // Modo de desenvolvimento: pula autenticação
    if (_is_dev_mode) {
      Logger.aviso(
        '[WrapperController] modo de desenvolvimento ativo — '
        'pulando verificação de autenticação',
      );
      Get.offAll(() => const HomeView());
      return;
    }

    final idioma_configurado = await _verificarIdiomaConfigurado();
    if (!idioma_configurado) {
      Get.off(() => const IdiomaView());
      return;
    }

    final autenticado = await _verificarAutenticacao();
    if (!autenticado) {
      Get.offAll(() => const LoginView());
      return;
    }

    final perfil_completo = await _verificarPerfilCompleto();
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
  Future<bool> _verificarIdiomaConfigurado() async {
    return PreferencesHelper.idioma_foi_configurado();
  }

  /// Verifica se usuário está autenticado via Amplify
  Future<bool> _verificarAutenticacao() async {
    return await _authRepository.estaAutenticado();
  }

  /// Verifica se perfil do usuário está completo
  Future<bool> _verificarPerfilCompleto() async {
    // backend ainda não implementou endpoint de verificação de perfil
    // quando implementar, consultar Firestore/API para verificar campos obrigatórios
    // campos a verificar: nome, telefone, data_nascimento, endereco, documento
    return true;
  }
}
