import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/auth/login/login_view.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_binding.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_view.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_documentos_view.dart';
import 'package:abely/features/inner_features/configuracoes/notificacoes/notificacoes_view.dart';
import 'package:abely/features/inner_features/configuracoes/configuracoes_view.dart';
import 'package:abely/core/views/legal/sobre_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Perfil.
class PerfilController extends GetxController {
  final is_loading = true.obs;
  final usuario = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    carregarPerfil();
  }

  /// Carrega dados do perfil do usuário do mock data.
  Future<void> carregarPerfil() async {
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    usuario.value = MockData.usuario;

    is_loading.value = false;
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
    // - Limpar preferências via PreferencesHelper (idioma pode manter)
    // - Fazer logout do Amplify Auth (pendente: implementação completa da autenticação aguardando banco de dados)
    // - Limpar cache local se houver
    
    // Navegar para Login (limpa pilha de navegação)
    Get.offAll(() => const LoginView());
  }
}
