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
  final carregando = false.obs;

  /// Mensagem de feedback para a view exibir.
  final mensagem_feedback = Rxn<String>();

  /// Tipo de feedback (sucesso ou erro).
  final tipo_feedback = Rxn<String>();

  @override
  void onInit() {
    super.onInit();
    carregar_clinica();
  }

  /// Carrega informações da clínica do repository.
  Future<void> carregar_clinica() async {
    carregando.value = true;

    try {
      final dados = await _repository.obter_clinica();
      clinica.value = dados;
    } catch (e) {
      Logger.erro('[MapaClinicaController] carregar_clinica — ${e.toString()}');
      _exibir_feedback('Erro ao carregar informações da clínica', 'erro');
    } finally {
      carregando.value = false;
    }
  }

  /// Abre Google Maps com a localização da clínica.
  Future<bool> abrir_google_maps() async {
    final dados = clinica.value;
    if (dados == null) return false;

    final url = Uri.parse(dados.google_maps_link);

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
        return true;
      } else {
        Logger.aviso('[MapaClinicaController] abrir_google_maps — canLaunchUrl retornou false');
        _exibir_feedback('Não foi possível abrir o Google Maps', 'erro');
        return false;
      }
    } catch (e) {
      Logger.erro('[MapaClinicaController] abrir_google_maps — ${e.toString()}');
      _exibir_feedback('Erro ao abrir o Google Maps', 'erro');
      return false;
    }
  }

  /// Copia endereço da clínica para a área de transferência.
  Future<bool> copiar_endereco() async {
    final dados = clinica.value;
    if (dados == null) return false;

    try {
      await Clipboard.setData(ClipboardData(text: dados.endereco_completo));
      _exibir_feedback('Endereço copiado!', 'sucesso');
      return true;
    } catch (e) {
      Logger.erro('[MapaClinicaController] copiar_endereco — ${e.toString()}');
      _exibir_feedback('Erro ao copiar endereço', 'erro');
      return false;
    }
  }

  /// Inicia ligação para a clínica.
  Future<bool> ligar_clinica() async {
    final dados = clinica.value;
    if (dados == null) return false;

    final url = Uri.parse('tel:${dados.telefone}');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
        return true;
      } else {
        Logger.aviso('[MapaClinicaController] ligar_clinica — canLaunchUrl retornou false');
        _exibir_feedback('Não foi possível iniciar a ligação', 'erro');
        return false;
      }
    } catch (e) {
      Logger.erro('[MapaClinicaController] ligar_clinica — ${e.toString()}');
      _exibir_feedback('Erro ao iniciar ligação', 'erro');
      return false;
    }
  }

  /// Abre WhatsApp da clínica.
  Future<bool> abrir_whatsapp() async {
    final dados = clinica.value;
    if (dados == null) return false;

    final url = Uri.parse('https://wa.me/${dados.whatsapp}');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
        return true;
      } else {
        Logger.aviso('[MapaClinicaController] abrir_whatsapp — canLaunchUrl retornou false');
        _exibir_feedback('Não foi possível abrir o WhatsApp', 'erro');
        return false;
      }
    } catch (e) {
      Logger.erro('[MapaClinicaController] abrir_whatsapp — ${e.toString()}');
      _exibir_feedback('Erro ao abrir WhatsApp', 'erro');
      return false;
    }
  }

  void _exibir_feedback(String mensagem, String tipo) {
    mensagem_feedback.value = mensagem;
    tipo_feedback.value = tipo;
  }
}
