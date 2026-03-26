import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/auth/authenticate/login/login_view.dart';
import 'package:abely/features/inner_features/perfil/edit/editprofile_binding.dart';
import 'package:abely/features/inner_features/perfil/edit/editprofile_view.dart';
import 'package:abely/features/inner_features/perfil/edit/editdocuments_view.dart';
import 'package:abely/features/inner_features/perfil/edit/editanamnesis_view.dart';
import 'package:abely/features/inner_features/configuracoes/notifications/notifications_view.dart';
import 'package:abely/features/inner_features/configuracoes/settings_view.dart';
import 'package:abely/features/inner_features/configuracoes/legal/about_view.dart';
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
    EditProfileBinding().dependencies();
    Get.to(() => const EditProfileView());
  }

  /// Navega para edição de documentos.
  void navegarParaEditarDocumentos() {
    EditProfileBinding().dependencies();
    Get.to(() => const EditDocumentsView());
  }

  /// Navega para edição de anamnese.
  void navegarParaEditarAnamnese() {
    EditProfileBinding().dependencies();
    Get.to(() => const EditAnamnesisView());
  }

  /// Navega para notificações.
  void navegarParaNotificacoes() {
    Get.to(() => const NotificationsView());
  }

  /// Navega para configurações.
  void navegarParaConfiguracoes() {
    Get.to(() => const SettingsView());
  }

  /// Navega para sobre.
  void navegarParaSobre() {
    Get.to(() => const AboutView());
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
