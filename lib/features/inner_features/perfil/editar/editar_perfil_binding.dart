import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/editar/editar_perfil_controller.dart';

/// Binding do fluxo de edição de perfil.
///
/// Registra o controller compartilhado pelas 2 views de edição:
/// - EditarPerfilView (informações pessoais)
/// - EditarDocumentosView (documentos)
class EditarPerfilBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditarPerfilController());
  }
}
