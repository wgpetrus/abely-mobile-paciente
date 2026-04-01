import 'package:latlong2/latlong.dart';

/// Modelo de dados da clínica.
class ClinicaModel {
  final String nome;
  final EnderecoClinica endereco;
  final String telefone;
  final String whatsapp;
  final Map<String, String> horario_funcionamento;
  final LatLng coordenadas;
  final String google_maps_link;

  const ClinicaModel({
    required this.nome,
    required this.endereco,
    required this.telefone,
    required this.whatsapp,
    required this.horario_funcionamento,
    required this.coordenadas,
    required this.google_maps_link,
  });

  /// Retorna endereço formatado em uma linha.
  String get endereco_completo {
    final complemento = endereco.complemento != null ? ', ${endereco.complemento}' : '';
    return '${endereco.rua}, ${endereco.numero}$complemento, ${endereco.bairro}, ${endereco.cidade} - ${endereco.uf}, CEP: ${endereco.cep}';
  }
}

/// Modelo de endereço da clínica.
class EnderecoClinica {
  final String rua;
  final String numero;
  final String? complemento;
  final String bairro;
  final String cidade;
  final String uf;
  final String cep;

  const EnderecoClinica({
    required this.rua,
    required this.numero,
    this.complemento,
    required this.bairro,
    required this.cidade,
    required this.uf,
    required this.cep,
  });
}
