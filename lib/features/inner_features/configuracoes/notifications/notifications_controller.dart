import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de notificações.
class NotificationsController extends GetxController {
  final notificacoes = <Map<String, dynamic>>[].obs;
  final carregando = true.obs;

  @override
  void onInit() {
    super.onInit();
    carregarNotificacoes();
  }

  /// Carrega notificações do mock data.
  void carregarNotificacoes() {
    carregando.value = true;
    
    // simula delay de carregamento
    Future.delayed(Duration(milliseconds: 500), () {
      notificacoes.value = MockData.getNotificacoes();
      carregando.value = false;
    });
  }

  /// Marca notificação como lida e navega para página relevante.
  void aoTocarNotificacao(Map<String, dynamic> notificacao) {
    // marca como lida
    if (notificacao['lida'] == false) {
      MockData.marcarNotificacaoComoLida(notificacao['id']);
      notificacao['lida'] = true;
      notificacoes.refresh();
    }

    // navega para página relevante baseado no tipo
    final tipo = notificacao['tipo'];
    final agendamentoId = notificacao['agendamentoId'];

    if (tipo == 'agendamento' && agendamentoId != null) {
      // navegar para detalhes do agendamento
      Get.back();
    } else if (tipo == 'lembrete' && agendamentoId != null) {
      // navegar para detalhes do agendamento
      Get.back();
    } else if (tipo == 'exame') {
      // navegar para histórico de exames (futuro)
      Get.back();
    } else if (tipo == 'avaliacao' && agendamentoId != null) {
      // navegar para tela de avaliação (futuro)
      Get.back();
    }
  }

  /// Marca todas as notificações como lidas.
  void marcarTodasComoLidas() {
    MockData.marcarTodasNotificacoesComoLidas();
    for (var notificacao in notificacoes) {
      notificacao['lida'] = true;
    }
    notificacoes.refresh();
  }
}
