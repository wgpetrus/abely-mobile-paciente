import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:abely/core/helpers/logger.dart';
import 'clinica_repository.dart';
import 'clinica_model.dart';

/// Gerencia o estado e fluxo da tela de localização da clínica.
class MapaClinicaController extends GetxController {
  final _repository = ClinicaRepository();

  /// Informações da clínica carregadas do repository.
  final clinica = Rxn<ClinicaModel>();

  /// Estado de carregamento dos dados.
  final is_loading = false.obs;

  /// Mensagem de feedback para a view exibir.
  final mensagem_feedback = Rxn<String>();

  /// Tipo de feedback (sucesso ou erro).
  final tipo_feedback = Rxn<String>();

  @override
  void onInit() {
    super.onInit();
    carregarClinica();
  }

  /// Carrega informações da clínica do repository.
  Future<void> carregarClinica() async {
    is_loading.value = true;

    try {
      final dados = await _repository.obterClinica();
      clinica.value = dados;
    } catch (e) {
      Logger.erro('[MapaClinicaController] carregarClinica — ${e.toString()}');
      _exibirFeedback('Erro ao carregar informações da clínica', 'erro');
    } finally {
      is_loading.value = false;
    }
  }

  /// Abre Google Maps com a localização da clínica.
  Future<bool> abrirGoogleMaps() async {
    final dados = clinica.value;
    if (dados == null) return false;

    final url = Uri.parse(dados.googlemaps_link);

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
        return true;
      } else {
        Logger.aviso('[MapaClinicaController] abrirGoogleMaps — canLaunchUrl retornou false');
        _exibirFeedback('Não foi possível abrir o Google Maps', 'erro');
        return false;
      }
    } catch (e) {
      Logger.erro('[MapaClinicaController] abrirGoogleMaps — ${e.toString()}');
      _exibirFeedback('Erro ao abrir o Google Maps', 'erro');
      return false;
    }
  }

  /// Copia endereço da clínica para a área de transferência.
  Future<bool> copiarEndereco() async {
    final dados = clinica.value;
    if (dados == null) return false;

    try {
      await Clipboard.setData(ClipboardData(text: dados.endereco_completo));
      _exibirFeedback('Endereço copiado!', 'sucesso');
      return true;
    } catch (e) {
      Logger.erro('[MapaClinicaController] copiarEndereco — ${e.toString()}');
      _exibirFeedback('Erro ao copiar endereço', 'erro');
      return false;
    }
  }

  /// Inicia ligação para a clínica.
  Future<bool> ligarClinica() async {
    final dados = clinica.value;
    if (dados == null) return false;

    final url = Uri.parse('tel:${dados.telefone}');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
        return true;
      } else {
        Logger.aviso('[MapaClinicaController] ligarClinica — canLaunchUrl retornou false');
        _exibirFeedback('Não foi possível iniciar a ligação', 'erro');
        return false;
      }
    } catch (e) {
      Logger.erro('[MapaClinicaController] ligarClinica — ${e.toString()}');
      _exibirFeedback('Erro ao iniciar ligação', 'erro');
      return false;
    }
  }

  /// Abre WhatsApp da clínica.
  Future<bool> abrirWhatsapp() async {
    final dados = clinica.value;
    if (dados == null) return false;

    final url = Uri.parse('https://wa.me/${dados.whatsapp}');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
        return true;
      } else {
        Logger.aviso('[MapaClinicaController] abrirWhatsapp — canLaunchUrl retornou false');
        _exibirFeedback('Não foi possível abrir o WhatsApp', 'erro');
        return false;
      }
    } catch (e) {
      Logger.erro('[MapaClinicaController] abrirWhatsapp — ${e.toString()}');
      _exibirFeedback('Erro ao abrir WhatsApp', 'erro');
      return false;
    }
  }

  void _exibirFeedback(String mensagem, String tipo) {
    mensagem_feedback.value = mensagem;
    tipo_feedback.value = tipo;
  }
}
