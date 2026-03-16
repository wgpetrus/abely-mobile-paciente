import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

/// Formatadores de texto centralizados do aplicativo.
///
/// Fornece máscaras padronizadas para campos de entrada usando MaskTextInputFormatter.
/// Todos os formatadores de texto do app devem ser definidos aqui.
///
/// Exemplo de uso:
/// ```dart
/// AbelyTextField(
///   label: 'Telefone',
///   inputFormatters: [DefaultFormatters.phone],
/// )
/// ```
class DefaultFormatters {
  /// Formatador para telefone: (##) #####-####
  static final phone = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatador para CPF: ###.###.###-##
  static final cpf = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatador para CEP: #####-###
  static final cep = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatador para data: ##/##/####
  static final date = MaskTextInputFormatter(
    mask: '##/##/####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatador para CNPJ: ##.###.###/####-##
  static final cnpj = MaskTextInputFormatter(
    mask: '##.###.###/####-##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatador para cartão de crédito: #### #### #### ####
  static final creditCard = MaskTextInputFormatter(
    mask: '#### #### #### ####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatador para validade de cartão: ##/##
  static final cardExpiry = MaskTextInputFormatter(
    mask: '##/##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  /// Formatador para CVV: ###
  static final cardCvv = MaskTextInputFormatter(
    mask: '###',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );
}
