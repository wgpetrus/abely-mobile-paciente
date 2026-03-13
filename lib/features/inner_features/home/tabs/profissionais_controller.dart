import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/features/inner_features/home/pages/searchdoctors_view.dart';
import 'package:abely/features/inner_features/home/pages/doctorprofile_view.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da aba Profissionais.
class ProfissionaisController extends GetxController {
  final carregando = true.obs;
  final medicosExibidos = <Map<String, dynamic>>[].obs;
  final filtroSelecionado = 'Todos'.obs;
  final textoBusca = ''.obs;

  final filtrosDisponiveis = <String>[
    'Todos',
    'Fisioterapeuta',
    'Psiquiatra',
    'Psicóloga',
    'Psicólogo',
    'Pediatra',
  ];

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

  /// Aplica filtro de especialidade.
  void aplicarFiltro(String especialidade) {
    filtroSelecionado.value = especialidade;
    _filtrarMedicos();
  }

  /// Filtra médicos por especialidade e busca.
  void _filtrarMedicos() {
    var medicos = MockData.medicos;

    // filtro por especialidade
    if (filtroSelecionado.value != 'Todos') {
      medicos = medicos
          .where((medico) =>
              medico['especialidade'] == filtroSelecionado.value)
          .toList();
    }

    // filtro por busca
    if (textoBusca.value.isNotEmpty) {
      final query = textoBusca.value.toLowerCase();
      medicos = medicos
          .where((medico) =>
              medico['nome'].toString().toLowerCase().contains(query) ||
              medico['especialidade'].toString().toLowerCase().contains(query))
          .toList();
    }

    medicosExibidos.value = medicos;
  }

  /// Atualiza busca.
  void atualizarBusca(String query) {
    textoBusca.value = query;
    _filtrarMedicos();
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
