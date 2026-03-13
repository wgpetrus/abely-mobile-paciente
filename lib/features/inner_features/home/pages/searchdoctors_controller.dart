import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';

/// Gerencia o estado e fluxo da tela de busca de médicos.
class SearchDoctorsController extends GetxController {
  final buscaController = TextEditingController();
  final medicos = <Map<String, dynamic>>[].obs;
  final medicosExibidos = <Map<String, dynamic>>[].obs;
  final carregando = true.obs;
  final buscando = false.obs;

  @override
  void onInit() {
    super.onInit();
    _carregarMedicos();
  }

  @override
  void onClose() {
    buscaController.dispose();
    super.onClose();
  }

  /// Carrega lista completa de médicos.
  void _carregarMedicos() {
    carregando.value = true;
    medicos.value = MockData.medicos;
    medicosExibidos.value = MockData.medicos;
    carregando.value = false;
  }

  /// Filtra médicos por nome ou especialidade.
  void buscarMedicos(String query) {
    if (query.isEmpty) {
      medicosExibidos.value = medicos;
      buscando.value = false;
      return;
    }

    buscando.value = true;

    // Simular delay de busca
    Future.delayed(const Duration(milliseconds: 300), () {
      medicosExibidos.value = MockData.buscarMedicosPorNome(query);
      buscando.value = false;
    });
  }

  /// Navega para perfil do médico.
  void navegarParaPerfil(String medicoId) {
    Get.back();
    // Navegação para DoctorProfileView será feita pela view
  }
}
