import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:abely/features/core_features/auth/selecionaridioma/selecionar_idioma_view.dart';
import 'package:abely/features/core_features/auth/autenticar/entrar/login_view.dart';
import 'package:abely/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de wrapper (checkpoint inicial).
///
/// Verifica o estado do usuário e navega para a rota apropriada:
/// - Idioma não configurado -> navega para SelectLanguage
/// - Não autenticado -> navega para Login
/// - Tudo completo -> navega para Home
class WrapperController extends GetxController {
  // TODO: Avaliar migração de GetStorage para SharedPreferences
  // GetStorage está sendo usado temporariamente, mas SharedPreferences é o package aprovado
  // Decisão pendente: manter GetStorage por performance ou migrar para SharedPreferences por padronização
  // ignore: unused_field
  final _storage = GetStorage();
  @override
  void onInit() {
    super.onInit();
    _verificarEstadoUsuario();
  }

  /// Verifica o estado do usuário e navega para a rota apropriada
  Future<void> _verificarEstadoUsuario() async {
    await Future.delayed(const Duration(seconds: 2));

    final idiomaConfigurado = await _verificarIdiomaConfigurado();
    if (!idiomaConfigurado) {
      Get.off(() => const SelectLanguageView());
      return;
    }

    final autenticado = await _verificarAutenticacao();
    if (!autenticado) {
      Get.offAll(() => const LoginView());
      return;
    }

    Get.offAll(() => const HomeView());
  }

  /// Verifica se usuário já configurou o idioma
  /// Retorna true se já configurou, false caso contrário
  Future<bool> _verificarIdiomaConfigurado() async {
    // TODO: Adicionar "_storage.read('idioma_configurado') ?? false;" para persistência
    final configurado = false;
    return configurado;
  }

  /// Verifica se usuário está autenticado
  Future<bool> _verificarAutenticacao() async {
    // TODO: Integrar com backend para verificar autenticação real
    // Aguardando definição da API de autenticação
    return false;
  }
}
