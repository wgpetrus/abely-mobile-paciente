import 'package:appwrite/appwrite.dart';
import 'package:abely/core/helpers/appwrite_environment.dart';

/// Cliente global do Appwrite configurado com as credenciais do projeto.
///
/// Usado para todas as operações com o backend Appwrite.
final Client client = Client()
    .setProject(Environment.appwriteProjectId)
    .setEndpoint(Environment.appwritePublicEndpoint);
