import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de receitas médicas.
class ReceitasController extends GetxController {
  final receitas = <Map<String, dynamic>>[].obs;
  final carregando = false.obs;
  final aba_atual = 0.obs;
  final status_filtro = 'Todas'.obs;

  @override
  void onInit() {
    super.onInit();
    carregar_receitas();
  }

  /// Carrega receitas do MockData com simulação de delay.
  Future<void> carregar_receitas() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    receitas.value = MockData.receitas;

    carregando.value = false;
  }

  /// Filtra receitas por status.
  void filtrar_por_status(String status) {
    status_filtro.value = status;

    if (status == 'Todas') {
      receitas.value = MockData.receitas;
    } else {
      // Mapear plural para singular conforme MockData
      final status_map = {
        'Ativas': 'ativa',
        'Vencidas': 'vencida',
      };
      final status_mock_data = status_map[status] ?? status.toLowerCase();
      receitas.value = MockData.getReceitasByStatus(status_mock_data);
    }
  }

  /// Verifica se receita está ativa ou vencida baseado na validade.
  bool verificar_validade(DateTime validade) {
    return validade.isAfter(DateTime.now());
  }

  /// Simula visualização de receita em PDF.
  void visualizar_receita(String id) {
    AbelySnackbar.info('Visualização de PDF será implementada em breve');
  }

  /// Simula compartilhamento de receita.
  void compartilhar_receita(String id) {
    AbelySnackbar.success('Receita compartilhada!');
  }
}
