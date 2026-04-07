import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/core_features/medicos/busca/buscar_medicos_view.dart';
import 'package:abely/features/core_features/medicos/perfil/perfil_medico_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Profissionais.
class ProfissionaisController extends GetxController {
  final is_loading = true.obs;
  final medicos_exibidos = <Map<String, dynamic>>[].obs;
  final texto_busca = ''.obs;

  // Estado dos filtros avançados
  final especialidade_selecionada = 'Todos'.obs;
  final avaliacao_minima = 0.0.obs;
  final faixapreco_min = 0.0.obs;
  final faixapreco_max = 1000.0.obs;
  final dia_semana = Rx<String?>(null);
  final periodo = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    carregarMedicos();
  }

  /// Carrega médicos do mock data.
  Future<void> carregarMedicos() async {
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    medicos_exibidos.value = MockData.medicos;

    is_loading.value = false;
  }

  /// Seleciona especialidade para filtro.
  void selecionarEspecialidade(String especialidade) {
    especialidade_selecionada.value = especialidade;
  }

  /// Seleciona avaliação mínima para filtro.
  void selecionarAvaliacaoMinima(double avaliacao) {
    avaliacao_minima.value = avaliacao;
  }

  /// Seleciona faixa de preço para filtro.
  void selecionarFaixaPreco(double min, double max) {
    faixapreco_min.value = min;
    faixapreco_max.value = max;
  }

  /// Seleciona dia da semana para filtro.
  void selecionarDiaSemana(String? dia) {
    dia_semana.value = dia;
  }

  /// Seleciona período para filtro.
  void selecionarPeriodo(String? periodoSelecionado) {
    periodo.value = periodoSelecionado;
  }

  /// Aplica filtros selecionados à lista de médicos.
  Future<void> aplicarFiltros() async {
    is_loading.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    var resultado = List<Map<String, dynamic>>.from(MockData.medicos);

    // filtro por especialidade
    if (especialidade_selecionada.value != 'Todos') {
      resultado = resultado.where((medico) {
        return medico['especialidade'] == especialidade_selecionada.value;
      }).toList();
    }

    // filtro por avaliação mínima
    if (avaliacao_minima.value > 0) {
      resultado = resultado.where((medico) {
        return medico['avaliacao'] >= avaliacao_minima.value;
      }).toList();
    }

    // filtro por faixa de preço
    resultado = resultado.where((medico) {
      final preco = medico['precoConsulta'] as double;
      return preco >= faixapreco_min.value && preco <= faixapreco_max.value;
    }).toList();

    // filtro por disponibilidade de período
    if (periodo.value != null) {
      resultado = resultado.where((medico) {
        final horarios = medico['horariosDisponiveis'] as List<dynamic>;
        return _verificarDisponibilidadePeriodo(horarios, periodo.value!);
      }).toList();
    }

    // filtro por busca
    if (texto_busca.value.isNotEmpty) {
      final query = texto_busca.value.toLowerCase();
      resultado = resultado
          .where((medico) =>
              medico['nome'].toString().toLowerCase().contains(query) ||
              medico['especialidade'].toString().toLowerCase().contains(query))
          .toList();
    }

    medicos_exibidos.value = resultado;
    is_loading.value = false;
  }

  /// Verifica se há horários disponíveis no período selecionado.
  bool _verificarDisponibilidadePeriodo(
      List<dynamic> horarios, String periodoSelecionado) {
    for (final horario in horarios) {
      final hora = int.parse(horario.toString().split(':')[0]);

      if (periodoSelecionado == 'Manhã' && hora >= 8 && hora < 12) {
        return true;
      } else if (periodoSelecionado == 'Tarde' && hora >= 12 && hora < 18) {
        return true;
      } else if (periodoSelecionado == 'Noite' && hora >= 18 && hora < 22) {
        return true;
      }
    }
    return false;
  }

  /// Limpa todos os filtros e restaura valores padrão.
  void limparFiltros() {
    especialidade_selecionada.value = 'Todos';
    avaliacao_minima.value = 0.0;
    faixapreco_min.value = 0.0;
    faixapreco_max.value = 1000.0;
    dia_semana.value = null;
    periodo.value = null;
    texto_busca.value = '';
    medicos_exibidos.value = MockData.medicos;
  }

  /// Atualiza busca instantaneamente sem loading.
  void atualizarBusca(String query) {
    texto_busca.value = query;
    _filtrarSemLoading();
  }

  /// Filtra lista instantaneamente sem loading fullscreen.
  void _filtrarSemLoading() {
    var resultado = List<Map<String, dynamic>>.from(MockData.medicos);

    // filtro por especialidade
    if (especialidade_selecionada.value != 'Todos') {
      resultado = resultado.where((medico) {
        return medico['especialidade'] == especialidade_selecionada.value;
      }).toList();
    }

    // filtro por avaliação mínima
    if (avaliacao_minima.value > 0) {
      resultado = resultado.where((medico) {
        return medico['avaliacao'] >= avaliacao_minima.value;
      }).toList();
    }

    // filtro por faixa de preço
    resultado = resultado.where((medico) {
      final preco = medico['precoConsulta'] as double;
      return preco >= faixapreco_min.value && preco <= faixapreco_max.value;
    }).toList();

    // filtro por disponibilidade de período
    if (periodo.value != null) {
      resultado = resultado.where((medico) {
        final horarios = medico['horariosDisponiveis'] as List<dynamic>;
        return _verificarDisponibilidadePeriodo(horarios, periodo.value!);
      }).toList();
    }

    // filtro por busca
    if (texto_busca.value.isNotEmpty) {
      final query = texto_busca.value.toLowerCase();
      resultado = resultado
          .where((medico) =>
              medico['nome'].toString().toLowerCase().contains(query) ||
              medico['especialidade'].toString().toLowerCase().contains(query))
          .toList();
    }

    medicos_exibidos.value = resultado;
  }

  /// Toggle favorito do médico.
  void toggleFavorito(String medicoId) {
    MockData.toggleFavorito(medicoId);
    medicos_exibidos.refresh();
  }

  /// Navega para busca avançada de médicos.
  void navegarParaBuscaAvancada() {
    Get.to(() => const BuscarMedicosView());
  }

  /// Navega para perfil do médico.
  void navegarParaPerfilMedico(String medicoId) {
    Get.to(
      () => const PerfilMedicoView(),
      arguments: medicoId,
    );
  }
}
