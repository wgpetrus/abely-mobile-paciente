import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Configurações de ambiente do Appwrite.
///
/// Centraliza as credenciais e endpoints do projeto Appwrite.
/// Valores carregados do arquivo .env para segurança.
class Environment {
  /// ID do projeto Appwrite
  static String get appwriteProjectId => dotenv.env['APPWRITE_PROJECT_ID'] ?? '';
  
  /// Nome do projeto Appwrite
  static String get appwriteProjectName => dotenv.env['APPWRITE_PROJECT_NAME'] ?? 'Abely';
  
  /// Endpoint público do Appwrite
  static String get appwritePublicEndpoint => dotenv.env['APPWRITE_PUBLIC_ENDPOINT'] ?? '';
}
