import 'package:get/get.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:abely/features/inner_features/home/tabs/inicio_controller.dart';
import 'package:abely/features/inner_features/home/tabs/profissionais_controller.dart';
import 'package:abely/features/inner_features/home/tabs/agendamentos_controller.dart';
import 'package:abely/features/inner_features/home/tabs/favoritos_controller.dart';
import 'package:abely/features/inner_features/home/tabs/perfil_controller.dart';

/// Binding da tela principal (Home) com suas 5 abas.
///
/// Registra todos os controllers necessários para a navegação por abas.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => InicioController());
    Get.lazyPut(() => ProfissionaisController());
    Get.lazyPut(() => AgendamentosController());
    Get.lazyPut(() => FavoritosController());
    Get.lazyPut(() => PerfilController());
  }
}
