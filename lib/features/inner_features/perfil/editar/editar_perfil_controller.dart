import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia a edição de perfil e documentos do usuário.
///
/// Controller único para os dois fluxos de edição.
class EditarPerfilController extends GetxController {
  // Controllers de informações pessoais
  final nomecompleto_controller = TextEditingController();
  final cpf_controller = TextEditingController();
  final datanascimento_controller = TextEditingController();
  final telefone_controller = TextEditingController();
  
  // Controllers de endereço
  final cep_controller = TextEditingController();
  final rua_controller = TextEditingController();
  final bairro_controller = TextEditingController();
  final numero_controller = TextEditingController();
  final complemento_controller = TextEditingController();
  final uf_controller = TextEditingController();
  final cidade_controller = TextEditingController();
  
  // Valores selecionados
  final genero_selecionado = Rx<String?>(null);
  
  // Estado de carregamento
  final is_loading = false.obs;
  
  // Chave do formulário
  final form_key = GlobalKey<FormState>();
  
  // Documentos
  final documentofrente_url = Rx<String?>(null);
  final documentoverso_url = Rx<String?>(null);
  final fazendoupload_frente = false.obs;
  final fazendoupload_verso = false.obs;
  final progressoupload_frente = 0.0.obs;
  final progressoupload_verso = 0.0.obs;
  
  @override
  void onInit() {
    super.onInit();
    carregarDadosUsuario();
  }
  
  @override
  void onClose() {
    nomecompleto_controller.dispose();
    cpf_controller.dispose();
    datanascimento_controller.dispose();
    telefone_controller.dispose();
    cep_controller.dispose();
    rua_controller.dispose();
    bairro_controller.dispose();
    numero_controller.dispose();
    complemento_controller.dispose();
    uf_controller.dispose();
    cidade_controller.dispose();
    super.onClose();
  }
  
  /// Carrega dados do usuário do mock para preencher os campos.
  void carregarDadosUsuario() {
    final usuario = MockData.usuario;
    
    // Informações pessoais
    nomecompleto_controller.text = usuario['nomeCompleto'] ?? '';
    cpf_controller.text = usuario['cpf'] ?? '';
    datanascimento_controller.text = _formatarData(usuario['dataNascimento']);
    telefone_controller.text = usuario['telefone'] ?? '';
    genero_selecionado.value = usuario['genero'];
    
    // Endereço
    final endereco = usuario['endereco'] as Map<String, dynamic>?;
    if (endereco != null) {
      cep_controller.text = endereco['cep'] ?? '';
      rua_controller.text = endereco['rua'] ?? '';
      bairro_controller.text = endereco['bairro'] ?? '';
      numero_controller.text = endereco['numero'] ?? '';
      complemento_controller.text = endereco['complemento'] ?? '';
      uf_controller.text = endereco['uf'] ?? '';
      cidade_controller.text = endereco['cidade'] ?? '';
    }
    
    // Documentos
    final documentos = usuario['documentos'] as Map<String, dynamic>?;
    if (documentos != null) {
      documentofrente_url.value = documentos['documentoFrente'];
      documentoverso_url.value = documentos['documentoVerso'];
    }
  }
  
  /// Formata DateTime para string DD/MM/YYYY.
  String _formatarData(dynamic data) {
    if (data == null) return '';
    if (data is! DateTime) return '';
    
    final dia = data.day.toString().padLeft(2, '0');
    final mes = data.month.toString().padLeft(2, '0');
    final ano = data.year.toString();
    
    return '$dia/$mes/$ano';
  }
  
  /// Converte string de data DD/MM/YYYY para DateTime.
  DateTime? _parseData(String dataStr) {
    if (dataStr.isEmpty || dataStr.length != 10) return null;
    
    try {
      final partes = dataStr.split('/');
      if (partes.length != 3) return null;
      
      final dia = int.parse(partes[0]);
      final mes = int.parse(partes[1]);
      final ano = int.parse(partes[2]);
      
      return DateTime(ano, mes, dia);
    } catch (e) {
      return null;
    }
  }
  
  /// Valida e salva informações pessoais.
  Future<void> salvarInformacoesPessoais() async {
    if (!form_key.currentState!.validate()) {
      return;
    }
    
    is_loading.value = true;
    
    // Simula delay de salvamento
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Salva dados no mock do usuário
    MockData.usuario['nomeCompleto'] = nomecompleto_controller.text;
    MockData.usuario['cpf'] = cpf_controller.text;
    MockData.usuario['dataNascimento'] = _parseData(datanascimento_controller.text);
    MockData.usuario['telefone'] = telefone_controller.text;
    MockData.usuario['genero'] = genero_selecionado.value;
    
    MockData.usuario['endereco'] = {
      'cep': cep_controller.text,
      'rua': rua_controller.text,
      'bairro': bairro_controller.text,
      'numero': numero_controller.text,
      'complemento': complemento_controller.text,
      'uf': uf_controller.text,
      'cidade': cidade_controller.text,
    };
    
    is_loading.value = false;
    
    AbelySnackbar.success('Perfil atualizado com sucesso!');
    Get.back();
  }
  
  /// Validador de campo obrigatório.
  String? validarCampoObrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }
  
  /// Validador de CPF (formato básico).
  String? validarCpf(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'CPF obrigatório';
    }
    
    // Remove formatação
    final cpfLimpo = valor.replaceAll(RegExp(r'[^\d]'), '');
    
    if (cpfLimpo.length != 11) {
      return 'CPF inválido';
    }
    
    return null;
  }
  
  /// Validador de data (formato básico).
  String? validarData(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'Data obrigatória';
    }
    
    if (valor.length != 10) {
      return 'Data inválida';
    }
    
    final data = _parseData(valor);
    if (data == null) {
      return 'Data inválida';
    }
    
    // Verifica se não é data futura
    if (data.isAfter(DateTime.now())) {
      return 'Data não pode ser futura';
    }
    
    return null;
  }
  
  /// Validador de telefone (formato básico).
  String? validarTelefone(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'Telefone obrigatório';
    }
    
    // Remove formatação
    final telefoneLimpo = valor.replaceAll(RegExp(r'[^\d]'), '');
    
    if (telefoneLimpo.length != 11) {
      return 'Telefone inválido';
    }
    
    return null;
  }
  
  /// Validador de CEP (formato básico).
  String? validarCep(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'CEP obrigatório';
    }
    
    // Remove formatação
    final cepLimpo = valor.replaceAll(RegExp(r'[^\d]'), '');
    
    if (cepLimpo.length != 8) {
      return 'CEP inválido';
    }
    
    return null;
  }
  
  /// Simula upload de documento frente.
  Future<void> uploadDocumentoFrente() async {
    fazendoupload_frente.value = true;
    progressoupload_frente.value = 0.0;
    
    // Simula progresso de upload
    for (var i = 0; i <= 100; i += 10) {
      await Future.delayed(const Duration(milliseconds: 100));
      progressoupload_frente.value = i / 100;
    }
    
    // Simula URL do documento após upload
    documentofrente_url.value = 'https://storage.mock.com/documentos/frente_${DateTime.now().millisecondsSinceEpoch}.jpg';
    fazendoupload_frente.value = false;
  }
  
  /// Simula upload de documento verso.
  Future<void> uploadDocumentoVerso() async {
    fazendoupload_verso.value = true;
    progressoupload_verso.value = 0.0;
    
    // Simula progresso de upload
    for (var i = 0; i <= 100; i += 10) {
      await Future.delayed(const Duration(milliseconds: 100));
      progressoupload_verso.value = i / 100;
    }
    
    // Simula URL do documento após upload
    documentoverso_url.value = 'https://storage.mock.com/documentos/verso_${DateTime.now().millisecondsSinceEpoch}.jpg';
    fazendoupload_verso.value = false;
  }
  
  /// Salva documentos.
  Future<void> salvarDocumentos() async {
    is_loading.value = true;
    
    // Simula delay de salvamento
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Salva URLs dos documentos no mock do usuário
    MockData.usuario['documentos'] = {
      'documentoFrente': documentofrente_url.value,
      'documentoVerso': documentoverso_url.value,
      'tipoDocumento': 'RG',
      'numeroDocumento': MockData.usuario['documentos']?['numeroDocumento'] ?? '',
    };
    
    is_loading.value = false;
    
    AbelySnackbar.success('Documentos atualizados com sucesso!');
    Get.back();
  }
}
