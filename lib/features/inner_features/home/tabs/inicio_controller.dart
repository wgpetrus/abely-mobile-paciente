import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/features/core_features/agendamentos/detalhes/detalhes_agendamento_view.dart';
import 'package:abely/features/core_features/agendamentos/consultas/detalhes/detalhes_consulta_view.dart';
import 'package:abely/features/core_features/medicos/perfil/perfil_medico_view.dart';
import 'package:abely/features/core_features/medicos/busca/buscar_medicos_view.dart';
import 'package:abely/features/inner_features/perfil/clinica/emergencia/emergencia_view.dart';
import 'package:abely/features/inner_features/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Início.
class InicioController extends GetxController {
  final carregando = true.obs;
  final proximo_agendamento = Rxn<Map<String, dynamic>>();
  final medico_proximo_agendamento = Rxn<Map<String, dynamic>>();
  final banners = <Map<String, dynamic>>[].obs;
  final medicos_recomendados = <Map<String, dynamic>>[].obs;

  // Controle de scroll e opacidade do header
  final scroll_controller = ScrollController();
  final header_opacity = 0.0.obs;
  static const double _scrollThreshold = 80.0;

  @override
  void onInit() {
    super.onInit();
    scroll_controller.addListener(_atualizar_opacidade_header);
    carregar_dados();
  }

  /// Atualiza opacidade do header baseado no scroll.
  void _atualizar_opacidade_header() {
    final offset = scroll_controller.offset;
    final nova_opacidade = (offset / _scrollThreshold).clamp(0.0, 1.0);
    header_opacity.value = nova_opacidade;
  }

  @override
  void onClose() {
    scroll_controller.dispose();
    super.onClose();
  }

  /// Carrega dados mockados para a tela inicial.
  Future<void> carregar_dados() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    proximo_agendamento.value = MockData.getProximoAgendamento();
    if (proximo_agendamento.value != null) {
      medico_proximo_agendamento.value =
          MockData.getMedicoById(proximo_agendamento.value!['medicoId']);
    }

    banners.value = MockData.banners;
    medicos_recomendados.value = MockData.getMedicosRecomendados();

    carregando.value = false;
  }

  /// Navega para calendário.
  void navegar_para_calendario() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para notificações.
  void navegar_para_notificacoes() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Busca em tempo real.
  void buscar(String query) {
    // Implementar busca em tempo real quando necessário
  }

  /// Realiza busca ao submeter.
  void realizar_busca(String query) {
    AbelySnackbar.info('Busca: $query');
  }

  /// Navega para médicos.
  void navegar_para_medicos() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para farmácias.
  void navegar_para_farmacias() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para clínicas.
  void navegar_para_clinicas() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para minha saúde.
  void navegar_para_minha_saude() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para exames.
  void navegar_para_exames() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para agendamentos.
  void navegar_para_agendamentos() {
    final homeController = Get.find<HomeController>();
    homeController.mudar_aba(2);
  }

  /// Navega para todos os agendamentos.
  void navegar_para_todos_agendamentos() {
    final homeController = Get.find<HomeController>();
    homeController.mudar_aba(2);
  }

  /// Navega para tratamentos.
  void navegar_para_tratamentos() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para assistente de IA.
  void navegar_para_assistente_ia() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para todos os chats do assistente.
  void navegar_para_todos_chats() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Envia nova mensagem para o assistente.
  void enviar_nova_mensagem() {
    AbelySnackbar.info('Em desenvolvimento');
  }

  /// Navega para detalhes do próximo agendamento baseado no status.
  void navegar_para_detalhes_agendamento() {
    if (proximo_agendamento.value != null) {
      final agendamento = proximo_agendamento.value!;
      
      if (agendamento['status'] == 'concluido') {
        Get.to(
          () => const DetalhesConsultaView(),
          arguments: agendamento['id'],
        );
      } else {
        Get.to(
          () => const DetalhesAgendamentoView(),
          arguments: agendamento['id'],
        );
      }
    }
  }

  /// Navega para página de agendar consulta.
  void navegar_para_agendar_consulta() {
    Get.to(() => const BuscarMedicosView());
  }

  /// Navega para página de histórico.
  void navegar_para_historico() {
    final homeController = Get.find<HomeController>();
    homeController.mudar_aba(2);
  }

  /// Navega para página de emergência.
  void navegar_para_emergencia() {
    Get.to(() => const EmergenciaView());
  }

  /// Navega para perfil do médico.
  void navegar_para_perfil_medico(String medicoId) {
    Get.to(
      () => const PerfilMedicoView(),
      arguments: medicoId,
    );
  }

  /// Toggle favorito do médico.
  void toggle_favorito(String medicoId) {
    final novo_estado = MockData.toggle_favorito(medicoId);
    
    final index = medicos_recomendados
        .indexWhere((medico) => medico['id'] == medicoId);
    if (index != -1) {
      medicos_recomendados[index] = {
        ...medicos_recomendados[index],
        'isFavorito': novo_estado,
      };
      medicos_recomendados.refresh();
    }
  }

  /// Filtro de especialidades
  final especialidade_selecionada = 0.obs;

  /// Filtra médicos por especialidade.
  void filtrar_por_especialidade(int index) {
    especialidade_selecionada.value = index;
    // Aqui virá a lógica de filtrar médicos quando a lista for implementada
  }

  /// Navega para todos os médicos.
  void navegar_para_todos_medicos() {
    AbelySnackbar.info('Em desenvolvimento');
  }
}
