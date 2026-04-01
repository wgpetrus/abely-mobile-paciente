import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'banner_widget.dart';
import 'package:abely/app_theme.dart';
import 'package:abely/core/widgets/scaffold/spacer_widget.dart';

/// Carrossel de banners com auto-play e indicador de página.
///
/// Exemplo:
/// ```dart
/// AbelyBannerCarousel(
///   banners: [
///     {'imagemUrl': 'url1', 'titulo': 'Banner 1', 'subtitulo': 'Descrição 1'},
///     {'imagemUrl': 'url2', 'titulo': 'Banner 2', 'subtitulo': 'Descrição 2'},
///   ],
///   height: 200,
///   autoPlayDuration: Duration(seconds: 5),
///   onBannerTap: (banner) {
///     // Ação ao tocar no banner
///   },
/// )
/// ```
class AbelyBannerCarousel extends StatefulWidget {
  final List<Map<String, dynamic>> banners;
  final double height;
  final Duration autoPlayDuration;
  final void Function(Map<String, dynamic>)? onBannerTap;

  const AbelyBannerCarousel({
    super.key,
    required this.banners,
    this.height = 200,
    this.autoPlayDuration = const Duration(seconds: 5),
    this.onBannerTap,
  });

  @override
  State<AbelyBannerCarousel> createState() => _AbelyBannerCarouselState();
}

class _AbelyBannerCarouselState extends State<AbelyBannerCarousel> {
  late PageController _pageController;
  int _currentPage = 0;
  Timer? _autoPlayTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _iniciarAutoPlay();
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  /// Inicia auto-play dos banners.
  void _iniciarAutoPlay() {
    if (widget.banners.isEmpty) return;

    _autoPlayTimer = Timer.periodic(widget.autoPlayDuration, (timer) {
      if (!mounted) return;

      final proximaPagina = (_currentPage + 1) % widget.banners.length;
      _pageController.animateToPage(
        proximaPagina,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  /// Atualiza página atual.
  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: widget.banners.length,
            itemBuilder: (context, index) {
              final banner = widget.banners[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                child: AbelyBannerCard(
                  imageUrl: banner['imagemUrl'],
                  title: banner['titulo'],
                  subtitle: banner['subtitulo'],
                  onTap: widget.onBannerTap != null
                      ? () => widget.onBannerTap!(banner)
                      : null,
                ),
              );
            },
          ),
        ),
        AbelySpacer.medium(),
        _buildIndicator(),
      ],
    );
  }

  /// Constrói indicador de página (dots).
  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        widget.banners.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: _currentPage == index ? 24 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.medium),
            color: _currentPage == index
                ? Get.theme.colorScheme.primary
                : Get.theme.colorScheme.primary.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }
}
