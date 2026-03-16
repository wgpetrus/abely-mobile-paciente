import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Avatar circular padronizado com suporte a imagem ou iniciais.
///
/// Variações:
/// - AbelyAvatar.small(): 32px
/// - AbelyAvatar.medium(): 48px
/// - AbelyAvatar.large(): 64px
/// - AbelyAvatar.xlarge(): 96px
///
/// Exemplo:
/// ```dart
/// AbelyAvatar.medium(
///   imageUrl: 'https://exemplo.com/foto.jpg',
///   name: 'João Silva',
/// )
/// ```
class AbelyAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final double size;
  final bool hasBorder;

  const AbelyAvatar({
    super.key,
    this.imageUrl,
    this.name,
    required this.size,
    this.hasBorder = false,
  });

  /// Avatar pequeno (32px)
  factory AbelyAvatar.small({
    String? imageUrl,
    String? name,
    bool hasBorder = false,
  }) {
    return AbelyAvatar(
      imageUrl: imageUrl,
      name: name,
      size: 32,
      hasBorder: hasBorder,
    );
  }

  /// Avatar médio (48px)
  factory AbelyAvatar.medium({
    String? imageUrl,
    String? name,
    bool hasBorder = false,
  }) {
    return AbelyAvatar(
      imageUrl: imageUrl,
      name: name,
      size: 48,
      hasBorder: hasBorder,
    );
  }

  /// Avatar grande (64px)
  factory AbelyAvatar.large({
    String? imageUrl,
    String? name,
    bool hasBorder = false,
  }) {
    return AbelyAvatar(
      imageUrl: imageUrl,
      name: name,
      size: 64,
      hasBorder: hasBorder,
    );
  }

  /// Avatar extra grande (96px)
  factory AbelyAvatar.xlarge({
    String? imageUrl,
    String? name,
    bool hasBorder = false,
  }) {
    return AbelyAvatar(
      imageUrl: imageUrl,
      name: name,
      size: 96,
      hasBorder: hasBorder,
    );
  }

  String _obterIniciais(String? nome) {
    if (nome == null || nome.trim().isEmpty) return '?';

    final palavras = nome.trim().split(' ').where((p) => p.isNotEmpty).toList();

    if (palavras.isEmpty) return '?';
    if (palavras.length == 1) {
      return palavras[0][0].toUpperCase();
    }

    return '${palavras.first[0]}${palavras.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final avatar = CircleAvatar(
      radius: size / 2,
      backgroundColor: Get.theme.colorScheme.primary.withValues(alpha: 0.12),
      backgroundImage: imageUrl != null && imageUrl!.isNotEmpty
          ? NetworkImage(imageUrl!)
          : null,
      child: imageUrl == null || imageUrl!.isEmpty
          ? Text(
              _obterIniciais(name),
              style: Get.textTheme.titleMedium?.copyWith(
                color: Get.theme.colorScheme.primary,
                fontSize: size * 0.38,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            )
          : null,
    );

    if (!hasBorder) return avatar;

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Get.theme.colorScheme.primary,
          width: 2.5,
        ),
      ),
      child: avatar,
    );
  }
}
