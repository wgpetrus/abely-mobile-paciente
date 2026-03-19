import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely/core/mocks/mock_data.dart';
import 'package:abely/core/widgets/dialogs/snackbar_widget.dart';

/// Gerencia a edição de perfil, documentos e anamnese do usuário.
///
/// Controller único para os três fluxos de edição.
class EditProfileController extends GetxController {
  // Controllers de informações pessoais
  final nomeCompletoController = TextEditingController();
  final cpfController = TextEditingController();
  final dataNascimentoController = TextEditingController();
  final telefoneController = TextEditingController();
  
  // Controllers de endereço
  final cepController = TextEditingController();
  final ruaController = TextEditingController();
  final bairroController = TextEditingController();
  final numeroController = TextEditingController();
  final complementoController = TextEditingController();
  final ufController = TextEditingController();
  final cidadeController = TextEditingController();
  
  // Valores selecionados
  final generoSelecionado = Rx<String?>(null);
  
  // Estado de carregamento
  final carregando = false.obs;
  
  // Chave do formulário
  final formKey = GlobalKey<FormState>();
  
  // Documentos
  final documentoFrenteUrl = Rx<String?>(null);
  final documentoVersoUrl = Rx<String?>(null);
  final fazendoUploadFrente = false.obs;
  final fazendoUploadVerso = false.obs;
  final progressoUploadFrente = 0.0.obs;
  final progressoUploadVerso = 0.0.obs;
  
  // Anamnese - Pergunta 1: Alergias
  final alergiaMedicamentos = false.obs;
  final alergiaAlimentos = false.obs;
  final alergiaPoeira = false.obs;
  final alergiaLatex = false.obs;
  final alergiaOutros = false.obs;
  final alergiaOutrosTextoController = TextEditingController();
  final semAlergias = false.obs;
  
  // Anamnese - Pergunta 2: Medicamentos
  final usaMedicamento = Rx<String?>(null);
  final medicamentosTextoController = TextEditingController();
  
  // Anamnese - Pergunta 3: Condições crônicas
  final condicaoDiabetes = false.obs;
  final condicaoHipertensao = false.obs;
  final condicaoAsma = false.obs;
  final condicaoCardiaco = false.obs;
  final condicaoOutros = false.obs;
  final condicaoOutrosTextoController = TextEditingController();
  final semCondicoes = false.obs;
  
  // Anamnese - Pergunta 4: Cirurgias
  final realizouCirurgia = Rx<String?>(null);
  final cirurgiasTextoController = TextEditingController();
  
  // Anamnese - Pergunta 5: Atividade física
  final praticaAtividade = Rx<String?>(null);
  
  // Anamnese - Pergunta 6: Saúde mental
  final saudeMental = Rx<String?>(null);
  
  // Controle do PageView da anamnese
  final pageController = PageController();
  final paginaAtualAnamnese = 0.obs;
  
  @override
  void onInit() {
    super.onInit();
    carregarDadosUsuario();
  }
  
  @override
  void onClose() {
    nomeCompletoController.dispose();
    cpfController.dispose();
    dataNascimentoController.dispose();
    telefoneController.dispose();
    cepController.dispose();
    ruaController.dispose();
    bairroController.dispose();
    numeroController.dispose();
    complementoController.dispose();
    ufController.dispose();
    cidadeController.dispose();
    alergiaOutrosTextoController.dispose();
    medicamentosTextoController.dispose();
    condicaoOutrosTextoController.dispose();
    cirurgiasTextoController.dispose();
    pageController.dispose();
    super.onClose();
  }
  
  /// Carrega dados do usuário do mock para preencher os campos.
  void carregarDadosUsuario() {
    final usuario = MockData.usuario;
    
    // Informações pessoais
    nomeCompletoController.text = usuario['nomeCompleto'] ?? '';
    cpfController.text = usuario['cpf'] ?? '';
    dataNascimentoController.text = _formatarData(usuario['dataNascimento']);
    telefoneController.text = usuario['telefone'] ?? '';
    generoSelecionado.value = usuario['genero'];
    
    // Endereço
    final endereco = usuario['endereco'] as Map<String, dynamic>?;
    if (endereco != null) {
      cepController.text = endereco['cep'] ?? '';
      ruaController.text = endereco['rua'] ?? '';
      bairroController.text = endereco['bairro'] ?? '';
      numeroController.text = endereco['numero'] ?? '';
      complementoController.text = endereco['complemento'] ?? '';
      ufController.text = endereco['uf'] ?? '';
      cidadeController.text = endereco['cidade'] ?? '';
    }
    
    // Documentos
    final documentos = usuario['documentos'] as Map<String, dynamic>?;
    if (documentos != null) {
      documentoFrenteUrl.value = documentos['documentoFrente'];
      documentoVersoUrl.value = documentos['documentoVerso'];
    }
    
    // Anamnese
    final anamnese = usuario['anamnese'] as Map<String, dynamic>?;
    if (anamnese != null) {
      // Alergias
      final alergias = anamnese['alergias'] as Map<String, dynamic>?;
      if (alergias != null) {
        alergiaMedicamentos.value = alergias['medicamentos'] ?? false;
        alergiaAlimentos.value = alergias['alimentos'] ?? false;
        alergiaPoeira.value = alergias['poeira'] ?? false;
        alergiaLatex.value = alergias['latex'] ?? false;
        alergiaOutros.value = alergias['outros'] ?? false;
        alergiaOutrosTextoController.text = alergias['outrosTexto'] ?? '';
        semAlergias.value = alergias['semAlergias'] ?? false;
      }
      
      // Medicamentos
      final medicamentos = anamnese['medicamentos'] as Map<String, dynamic>?;
      if (medicamentos != null) {
        usaMedicamento.value = medicamentos['usa'];
        medicamentosTextoController.text = medicamentos['quais'] ?? '';
      }
      
      // Condições crônicas
      final condicoes = anamnese['condicoesCronicas'] as Map<String, dynamic>?;
      if (condicoes != null) {
        condicaoDiabetes.value = condicoes['diabetes'] ?? false;
        condicaoHipertensao.value = condicoes['hipertensao'] ?? false;
        condicaoAsma.value = condicoes['asma'] ?? false;
        condicaoCardiaco.value = condicoes['cardiaco'] ?? false;
        condicaoOutros.value = condicoes['outros'] ?? false;
        condicaoOutrosTextoController.text = condicoes['outrosTexto'] ?? '';
        semCondicoes.value = condicoes['semCondicoes'] ?? false;
      }
      
      // Cirurgias
      final cirurgias = anamnese['cirurgias'] as Map<String, dynamic>?;
      if (cirurgias != null) {
        realizouCirurgia.value = cirurgias['realizou'];
        cirurgiasTextoController.text = cirurgias['quais'] ?? '';
      }
      
      // Atividade física
      praticaAtividade.value = anamnese['atividadeFisica'];
      
      // Saúde mental
      saudeMental.value = anamnese['saudeMental'];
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
    if (!formKey.currentState!.validate()) {
      return;
    }
    
    carregando.value = true;
    
    // Simula delay de salvamento
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Salva dados no mock do usuário
    MockData.usuario['nomeCompleto'] = nomeCompletoController.text;
    MockData.usuario['cpf'] = cpfController.text;
    MockData.usuario['dataNascimento'] = _parseData(dataNascimentoController.text);
    MockData.usuario['telefone'] = telefoneController.text;
    MockData.usuario['genero'] = generoSelecionado.value;
    
    MockData.usuario['endereco'] = {
      'cep': cepController.text,
      'rua': ruaController.text,
      'bairro': bairroController.text,
      'numero': numeroController.text,
      'complemento': complementoController.text,
      'uf': ufController.text,
      'cidade': cidadeController.text,
    };
    
    carregando.value = false;
    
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
    fazendoUploadFrente.value = true;
    progressoUploadFrente.value = 0.0;
    
    // Simula progresso de upload
    for (var i = 0; i <= 100; i += 10) {
      await Future.delayed(const Duration(milliseconds: 100));
      progressoUploadFrente.value = i / 100;
    }
    
    // Simula URL do documento após upload
    documentoFrenteUrl.value = 'https://storage.mock.com/documentos/frente_${DateTime.now().millisecondsSinceEpoch}.jpg';
    fazendoUploadFrente.value = false;
  }
  
  /// Simula upload de documento verso.
  Future<void> uploadDocumentoVerso() async {
    fazendoUploadVerso.value = true;
    progressoUploadVerso.value = 0.0;
    
    // Simula progresso de upload
    for (var i = 0; i <= 100; i += 10) {
      await Future.delayed(const Duration(milliseconds: 100));
      progressoUploadVerso.value = i / 100;
    }
    
    // Simula URL do documento após upload
    documentoVersoUrl.value = 'https://storage.mock.com/documentos/verso_${DateTime.now().millisecondsSinceEpoch}.jpg';
    fazendoUploadVerso.value = false;
  }
  
  /// Salva documentos.
  Future<void> salvarDocumentos() async {
    carregando.value = true;
    
    // Simula delay de salvamento
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Salva URLs dos documentos no mock do usuário
    MockData.usuario['documentos'] = {
      'documentoFrente': documentoFrenteUrl.value,
      'documentoVerso': documentoVersoUrl.value,
      'tipoDocumento': 'RG',
      'numeroDocumento': MockData.usuario['documentos']?['numeroDocumento'] ?? '',
    };
    
    carregando.value = false;
    
    AbelySnackbar.success('Documentos atualizados com sucesso!');
    Get.back();
  }
  
  /// Avança para próxima pergunta da anamnese.
  void proximaPergunta() {
    if (paginaAtualAnamnese.value < 5) {
      paginaAtualAnamnese.value++;
      pageController.animateToPage(
        paginaAtualAnamnese.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  
  /// Volta para pergunta anterior da anamnese.
  void voltarPergunta() {
    if (paginaAtualAnamnese.value > 0) {
      paginaAtualAnamnese.value--;
      pageController.animateToPage(
        paginaAtualAnamnese.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
  
  /// Salva anamnese.
  Future<void> salvarAnamnese() async {
    carregando.value = true;
    
    // Simula delay de salvamento
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Monta objeto de respostas da anamnese
    final respostasAnamnese = {
      'alergias': {
        'medicamentos': alergiaMedicamentos.value,
        'alimentos': alergiaAlimentos.value,
        'poeira': alergiaPoeira.value,
        'latex': alergiaLatex.value,
        'outros': alergiaOutros.value,
        'outrosTexto': alergiaOutrosTextoController.text,
        'semAlergias': semAlergias.value,
      },
      'medicamentos': {
        'usa': usaMedicamento.value,
        'quais': medicamentosTextoController.text,
      },
      'condicoesCronicas': {
        'diabetes': condicaoDiabetes.value,
        'hipertensao': condicaoHipertensao.value,
        'asma': condicaoAsma.value,
        'cardiaco': condicaoCardiaco.value,
        'outros': condicaoOutros.value,
        'outrosTexto': condicaoOutrosTextoController.text,
        'semCondicoes': semCondicoes.value,
      },
      'cirurgias': {
        'realizou': realizouCirurgia.value,
        'quais': cirurgiasTextoController.text,
      },
      'atividadeFisica': praticaAtividade.value,
      'saudeMental': saudeMental.value,
    };
    
    // Salva anamnese no mock do usuário
    MockData.usuario['anamnese'] = respostasAnamnese;
    
    carregando.value = false;
    
    AbelySnackbar.success('Anamnese atualizada com sucesso!');
    Get.back();
  }
}
