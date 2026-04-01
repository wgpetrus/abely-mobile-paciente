import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Configuração do AWS Amplify Auth Cognito.
///
/// Centraliza as credenciais e configurações do Amplify,
/// carregadas a partir das variáveis de ambiente (.env).
class AmplifyConfig {
  /// User Pool ID do AWS Cognito
  static String get userPoolId => dotenv.env['AMPLIFY_USER_POOL_ID'] ?? '';

  /// App Client ID do AWS Cognito
  static String get appClientId => dotenv.env['AMPLIFY_APP_CLIENT_ID'] ?? '';

  /// Região AWS onde o User Pool está configurado
  static String get region => dotenv.env['AMPLIFY_REGION'] ?? '';

  /// Identity Pool ID do AWS Cognito (opcional)
  static String get identityPoolId =>
      dotenv.env['AMPLIFY_IDENTITY_POOL_ID'] ?? '';

  /// Verifica se todas as configurações obrigatórias estão presentes
  static bool get configurado {
    return userPoolId.isNotEmpty &&
        appClientId.isNotEmpty &&
        region.isNotEmpty;
  }

  /// Retorna configuração em formato JSON para o Amplify
  ///
  /// Estrutura manual de configuração do Amplify Auth Cognito.
  /// Backend ainda não forneceu arquivo amplify_outputs.json oficial.
  static Map<String, dynamic> get amplifyConfiguration {
    return {
      'UserAgent': 'aws-amplify-cli/2.0',
      'Version': '1.0',
      'auth': {
        'plugins': {
          'awsCognitoAuthPlugin': {
            'UserAgent': 'aws-amplify-cli/0.1.0',
            'Version': '0.1.0',
            'IdentityManager': {
              'Default': {},
            },
            'CredentialsProvider': {
              'CognitoIdentity': {
                'Default': {
                  'PoolId': identityPoolId,
                  'Region': region,
                },
              },
            },
            'CognitoUserPool': {
              'Default': {
                'PoolId': userPoolId,
                'AppClientId': appClientId,
                'Region': region,
              },
            },
            'Auth': {
              'Default': {
                'authenticationFlowType': 'CUSTOM_AUTH',
              },
            },
          },
        },
      },
    };
  }
}
