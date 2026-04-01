import 'package:latlong2/latlong.dart';
import 'clinica_model.dart';

/// Centraliza acesso aos dados da clínica.
class ClinicaRepository {
  /// Retorna informações da clínica.
  ///
  /// Dados reais extraídos do link: https://maps.app.goo.gl/wZTJPSDEoVcFZJq69
  Future<ClinicaModel> obter_clinica() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return const ClinicaModel(
      nome: 'Clínica Pablo Macêdo',
      endereco: EnderecoClinica(
        rua: 'Av. João Dias',
        numero: '999 B',
        complemento: null,
        bairro: 'Centro',
        cidade: 'São Raimundo Nonato',
        uf: 'PI',
        cep: '64770-000',
      ),
      telefone: '(89) 98116-1817',
      whatsapp: '5589981161817',
      horario_funcionamento: {
        'Segunda-feira': '08:00 - 18:00',
        'Terça-feira': '08:00 - 18:00',
        'Quarta-feira': '08:00 - 18:00',
        'Quinta-feira': '08:00 - 18:00',
        'Sexta-feira': '08:00 - 18:00',
        'Sábado': '08:00 - 12:00',
        'Domingo': 'Fechado',
      },
      // coordenadas reais: -9.018127, -42.6936184
      coordenadas: LatLng(-9.018127, -42.6936184),
      // link direto do Google Maps com informações da clínica
      google_maps_link: 'https://maps.app.goo.gl/wZTJPSDEoVcFZJq69',
    );
  }
}
