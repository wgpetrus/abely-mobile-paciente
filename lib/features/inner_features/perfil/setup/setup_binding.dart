import 'package:get/get.dart';
import 'package:abely/features/inner_features/perfil/setup/setup_controller.dart';

/// Binding do fluxo de setup inicial do perfil.
///
/// Registra o controller do fluxo de 3 etapas (informações, documentos, anamnese).
class SetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SetupController());
  }
}
