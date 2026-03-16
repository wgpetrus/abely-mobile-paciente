import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/edit/editprofile_controller.dart';

/// Binding do fluxo de edição de perfil.
///
/// Registra o controller compartilhado pelas 3 views de edição:
/// - EditProfileView (informações pessoais)
/// - EditDocumentsView (documentos)
/// - EditAnamnesisView (anamnese)
class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditProfileController());
  }
}
