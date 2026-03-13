/// Helper de validações reutilizáveis do aplicativo.
///
/// Centraliza todas as validações genéricas de formulários.
/// Validações específicas de feature devem ficar no controller da feature.
///
/// Exemplo de uso:
/// ```dart
/// AbelyTextField(
///   label: 'Email',
///   validator: ValidationsHelper.email,
/// )
///
/// AbelyTextField(
///   label: 'Nome',
///   validator: ValidationsHelper.required('Nome é obrigatório'),
/// )
/// ```
class ValidationsHelper {
  // TODO: Implementar validações quando necessário
  
  /// Valida campo obrigatório.
  ///
  /// Retorna mensagem de erro se campo estiver vazio.
  // static String? Function(String?) required([String? message]) {
  //   return (value) {
  //     if (value == null || value.trim().isEmpty) {
  //       return message ?? 'Campo obrigatório';
  //     }
  //     return null;
  //   };
  // }
  
  /// Valida formato de email.
  // static String? email(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Email é obrigatório';
  //   }
  //   
  //   final emailRegex = RegExp(
  //     r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  //   );
  //   
  //   if (!emailRegex.hasMatch(value)) {
  //     return 'Email inválido';
  //   }
  //   
  //   return null;
  // }
  
  /// Valida CPF.
  // static String? cpf(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'CPF é obrigatório';
  //   }
  //   
  //   // Remover formatação
  //   final numbers = value.replaceAll(RegExp(r'[^0-9]'), '');
  //   
  //   if (numbers.length != 11) {
  //     return 'CPF deve ter 11 dígitos';
  //   }
  //   
  //   // TODO: Implementar validação de dígitos verificadores
  //   
  //   return null;
  // }
  
  /// Valida telefone brasileiro.
  // static String? phone(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Telefone é obrigatório';
  //   }
  //   
  //   // Remover formatação
  //   final numbers = value.replaceAll(RegExp(r'[^0-9]'), '');
  //   
  //   if (numbers.length < 10 || numbers.length > 11) {
  //     return 'Telefone inválido';
  //   }
  //   
  //   return null;
  // }
  
  /// Valida CEP.
  // static String? cep(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'CEP é obrigatório';
  //   }
  //   
  //   // Remover formatação
  //   final numbers = value.replaceAll(RegExp(r'[^0-9]'), '');
  //   
  //   if (numbers.length != 8) {
  //     return 'CEP deve ter 8 dígitos';
  //   }
  //   
  //   return null;
  // }
  
  /// Valida senha forte.
  ///
  /// Mínimo 8 caracteres, pelo menos uma letra maiúscula, uma minúscula e um número.
  // static String? strongPassword(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Senha é obrigatória';
  //   }
  //   
  //   if (value.length < 8) {
  //     return 'Senha deve ter no mínimo 8 caracteres';
  //   }
  //   
  //   if (!value.contains(RegExp(r'[A-Z]'))) {
  //     return 'Senha deve conter pelo menos uma letra maiúscula';
  //   }
  //   
  //   if (!value.contains(RegExp(r'[a-z]'))) {
  //     return 'Senha deve conter pelo menos uma letra minúscula';
  //   }
  //   
  //   if (!value.contains(RegExp(r'[0-9]'))) {
  //     return 'Senha deve conter pelo menos um número';
  //   }
  //   
  //   return null;
  // }
  
  /// Valida se duas senhas são iguais.
  // static String? Function(String?) confirmPassword(String password) {
  //   return (value) {
  //     if (value == null || value.isEmpty) {
  //       return 'Confirmação de senha é obrigatória';
  //     }
  //     
  //     if (value != password) {
  //       return 'Senhas não conferem';
  //     }
  //     
  //     return null;
  //   };
  // }
  
  /// Valida tamanho mínimo.
  // static String? Function(String?) minLength(int min, [String? message]) {
  //   return (value) {
  //     if (value == null || value.isEmpty) {
  //       return message ?? 'Campo obrigatório';
  //     }
  //     
  //     if (value.length < min) {
  //       return message ?? 'Mínimo de $min caracteres';
  //     }
  //     
  //     return null;
  //   };
  // }
  
  /// Valida tamanho máximo.
  // static String? Function(String?) maxLength(int max, [String? message]) {
  //   return (value) {
  //     if (value != null && value.length > max) {
  //       return message ?? 'Máximo de $max caracteres';
  //     }
  //     
  //     return null;
  //   };
  // }
  
  /// Combina múltiplos validadores.
  ///
  /// Executa validadores em sequência e retorna primeiro erro encontrado.
  // static String? Function(String?) combine(
  //   List<String? Function(String?)> validators,
  // ) {
  //   return (value) {
  //     for (final validator in validators) {
  //       final error = validator(value);
  //       if (error != null) {
  //         return error;
  //       }
  //     }
  //     return null;
  //   };
  // }
}
