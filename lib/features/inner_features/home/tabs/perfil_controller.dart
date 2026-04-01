import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/auth/autenticar/entrar/login_view.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_binding.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_view.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_documentos_view.dart';
import 'package:abely/features/inner_features/configuracoes/notificacoes/notificacoes_view.dart';
import 'package:abely/features/inner_features/configuracoes/configuracoes_view.dart';
import 'package:abely/core/views/legal/sobre_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Perfil.
class PerfilController extends GetxController {
  final carregando = true.obs;
  final usuario = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    carregar_perfil();
  }

  /// Carrega dados do perfil do usuário do mock data.
  Future<void> carregar_perfil() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    usuario.value = MockData.usuario;

    carregando.value = false;
  }

  /// Navega para edição de perfil.
  void navegar_para_editar_perfil() {
    EditarPerfilBinding().dependencies();
    Get.to(() => const EditarPerfilView());
  }

  /// Navega para edição de documentos.
  void navegar_para_editar_documentos() {
    EditarPerfilBinding().dependencies();
    Get.to(() => const EditarDocumentosView());
  }

  /// Navega para notificações.
  void navegar_para_notificacoes() {
    Get.to(() => const NotificacoesView());
  }

  /// Navega para configurações.
  void navegar_para_configuracoes() {
    Get.to(() => const ConfiguracoesView());
  }

  /// Navega para sobre.
  void navegar_para_sobre() {
    Get.to(() => const SobreView());
  }

  /// Realiza logout do usuário.
  void realizar_logout() {
    // TODO: Implementação futura - Limpar sessão
    // - Limpar preferências via PreferencesHelper (idioma pode manter)
    // - Fazer logout do Amplify Auth (pendente: implementação completa da autenticação aguardando banco de dados)
    // - Limpar cache local se houver
    
    // Navegar para Login (limpa pilha de navegação)
    Get.offAll(() => const LoginView());
  }
}
