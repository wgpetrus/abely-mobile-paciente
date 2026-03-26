import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/auth/autenticar/entrar/login_view.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_binding.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_view.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_documentos_view.dart';
import 'package:abely/features/inner_features/configuracoes/notificacoes/notificacoes_view.dart';
import 'package:abely/features/inner_features/configuracoes/configuracoes_view.dart';
import 'package:abely/features/inner_features/configuracoes/legal/sobre_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Perfil.
class PerfilController extends GetxController {
  final carregando = true.obs;
  final usuario = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    carregarPerfil();
  }

  /// Carrega dados do perfil do usuário do mock data.
  Future<void> carregarPerfil() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    usuario.value = MockData.usuario;

    carregando.value = false;
  }

  /// Navega para edição de perfil.
  void navegarParaEditarPerfil() {
    EditarPerfilBinding().dependencies();
    Get.to(() => const EditarPerfilView());
  }

  /// Navega para edição de documentos.
  void navegarParaEditarDocumentos() {
    EditarPerfilBinding().dependencies();
    Get.to(() => const EditarDocumentosView());
  }

  /// Navega para notificações.
  void navegarParaNotificacoes() {
    Get.to(() => const NotificacoesView());
  }

  /// Navega para configurações.
  void navegarParaConfiguracoes() {
    Get.to(() => const ConfiguracoesView());
  }

  /// Navega para sobre.
  void navegarParaSobre() {
    Get.to(() => const SobreView());
  }

  /// Realiza logout do usuário.
  void realizarLogout() {
    // TODO: Implementação futura - Limpar sessão
    // - Limpar GetStorage (idioma pode manter)
    // - Fazer logout do Firebase Auth
    // - Limpar cache local se houver
    
    // Navegar para Login (limpa pilha de navegação)
    Get.offAll(() => const LoginView());
  }
}
