import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Reusable widget for assets image with safety fallback.
class AppAssetImage extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final int? cacheWidth;
  final int? cacheHeight;

  const AppAssetImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.cacheWidth,
    this.cacheHeight,
  });

  int? _clampCacheSize(double? size, int? customCacheSize) {
    if (customCacheSize != null) {
      return customCacheSize.clamp(0, 1200);
    }
    if (size != null && size.isFinite && size > 0) {
      final calculated = (size * 2.5).round();
      return calculated.clamp(0, 1200);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final resolvedCacheWidth = _clampCacheSize(width, cacheWidth);
    final resolvedCacheHeight = _clampCacheSize(height, cacheHeight);

    return Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      cacheWidth: resolvedCacheWidth,
      cacheHeight: resolvedCacheHeight,
      errorBuilder: (context, error, stackTrace) {
        // Fallback display if asset is missing or corrupt
        return Container(
          width: width ?? double.infinity,
          height: height ?? double.infinity,
          decoration: BoxDecoration(
            color: AppColors.border.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.broken_image_outlined,
                color: AppColors.textTertiary,
                size: 28,
              ),
              SizedBox(height: 4),
              Text(
                'Gagal memuat gambar',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}
