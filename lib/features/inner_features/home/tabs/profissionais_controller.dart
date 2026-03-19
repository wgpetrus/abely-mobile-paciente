import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/medicos/search/searchdoctors_view.dart';
import 'package:abely/features/inner_features/medicos/profile/doctorprofile_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Profissionais.
class ProfissionaisController extends GetxController {
  final carregando = true.obs;
  final medicosExibidos = <Map<String, dynamic>>[].obs;
  final textoBusca = ''.obs;

  // Estado dos filtros avançados
  final especialidadeSelecionada = 'Todos'.obs;
  final avaliacaoMinima = 0.0.obs;
  final faixaPrecoMin = 0.0.obs;
  final faixaPrecoMax = 1000.0.obs;
  final diaSemana = Rx<String?>(null);
  final periodo = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    carregarMedicos();
  }

  /// Carrega médicos do mock data.
  Future<void> carregarMedicos() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    medicosExibidos.value = MockData.medicos;

    carregando.value = false;
  }

  /// Seleciona especialidade para filtro.
  void selecionarEspecialidade(String especialidade) {
    especialidadeSelecionada.value = especialidade;
  }

  /// Seleciona avaliação mínima para filtro.
  void selecionarAvaliacaoMinima(double avaliacao) {
    avaliacaoMinima.value = avaliacao;
  }

  /// Seleciona faixa de preço para filtro.
  void selecionarFaixaPreco(double min, double max) {
    faixaPrecoMin.value = min;
    faixaPrecoMax.value = max;
  }

  /// Seleciona dia da semana para filtro.
  void selecionarDiaSemana(String? dia) {
    diaSemana.value = dia;
  }

  /// Seleciona período para filtro.
  void selecionarPeriodo(String? periodoSelecionado) {
    periodo.value = periodoSelecionado;
  }

  /// Aplica filtros selecionados à lista de médicos.
  Future<void> aplicarFiltros() async {
    carregando.value = true;

    await Future.delayed(const Duration(milliseconds: 500));

    var resultado = List<Map<String, dynamic>>.from(MockData.medicos);

    // filtro por especialidade
    if (especialidadeSelecionada.value != 'Todos') {
      resultado = resultado.where((medico) {
        return medico['especialidade'] == especialidadeSelecionada.value;
      }).toList();
    }

    // filtro por avaliação mínima
    if (avaliacaoMinima.value > 0) {
      resultado = resultado.where((medico) {
        return medico['avaliacao'] >= avaliacaoMinima.value;
      }).toList();
    }

    // filtro por faixa de preço
    resultado = resultado.where((medico) {
      final preco = medico['precoConsulta'] as double;
      return preco >= faixaPrecoMin.value && preco <= faixaPrecoMax.value;
    }).toList();

    // filtro por disponibilidade de período
    if (periodo.value != null) {
      resultado = resultado.where((medico) {
        final horarios = medico['horariosDisponiveis'] as List<dynamic>;
        return _verificarDisponibilidadePeriodo(horarios, periodo.value!);
      }).toList();
    }

    // filtro por busca
    if (textoBusca.value.isNotEmpty) {
      final query = textoBusca.value.toLowerCase();
      resultado = resultado
          .where((medico) =>
              medico['nome'].toString().toLowerCase().contains(query) ||
              medico['especialidade'].toString().toLowerCase().contains(query))
          .toList();
    }

    medicosExibidos.value = resultado;
    carregando.value = false;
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
    especialidadeSelecionada.value = 'Todos';
    avaliacaoMinima.value = 0.0;
    faixaPrecoMin.value = 0.0;
    faixaPrecoMax.value = 1000.0;
    diaSemana.value = null;
    periodo.value = null;
    textoBusca.value = '';
    medicosExibidos.value = MockData.medicos;
  }

  /// Atualiza busca instantaneamente sem loading.
  void atualizarBusca(String query) {
    textoBusca.value = query;
    _filtrarSemLoading();
  }

  /// Filtra lista instantaneamente sem loading fullscreen.
  void _filtrarSemLoading() {
    var resultado = List<Map<String, dynamic>>.from(MockData.medicos);

    // filtro por especialidade
    if (especialidadeSelecionada.value != 'Todos') {
      resultado = resultado.where((medico) {
        return medico['especialidade'] == especialidadeSelecionada.value;
      }).toList();
    }

    // filtro por avaliação mínima
    if (avaliacaoMinima.value > 0) {
      resultado = resultado.where((medico) {
        return medico['avaliacao'] >= avaliacaoMinima.value;
      }).toList();
    }

    // filtro por faixa de preço
    resultado = resultado.where((medico) {
      final preco = medico['precoConsulta'] as double;
      return preco >= faixaPrecoMin.value && preco <= faixaPrecoMax.value;
    }).toList();

    // filtro por disponibilidade de período
    if (periodo.value != null) {
      resultado = resultado.where((medico) {
        final horarios = medico['horariosDisponiveis'] as List<dynamic>;
        return _verificarDisponibilidadePeriodo(horarios, periodo.value!);
      }).toList();
    }

    // filtro por busca
    if (textoBusca.value.isNotEmpty) {
      final query = textoBusca.value.toLowerCase();
      resultado = resultado
          .where((medico) =>
              medico['nome'].toString().toLowerCase().contains(query) ||
              medico['especialidade'].toString().toLowerCase().contains(query))
          .toList();
    }

    medicosExibidos.value = resultado;
  }

  /// Toggle favorito do médico.
  void toggleFavorito(String medicoId) {
    MockData.toggleFavorito(medicoId);
    medicosExibidos.refresh();
  }

  /// Navega para busca avançada de médicos.
  void navegarParaBuscaAvancada() {
    Get.to(() => const SearchDoctorsView());
  }

  /// Navega para perfil do médico.
  void navegarParaPerfilMedico(String medicoId) {
    Get.to(
      () => const DoctorProfileView(),
      arguments: medicoId,
    );
  }
}
