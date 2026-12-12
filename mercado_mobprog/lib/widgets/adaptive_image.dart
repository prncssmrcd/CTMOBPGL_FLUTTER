import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

// Displays an asset image or a network image and provides the same fallback
// when the selected value is empty or the image cannot be loaded.
// Asset paths take priority so the app remains useful when offline.

class AdaptiveImage extends StatelessWidget {
  const AdaptiveImage({
    super.key,
    this.assetPath,
    this.networkUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.fallbackIcon = Icons.image_not_supported_outlined,
  });

  final String? assetPath;
  final String? networkUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final IconData fallbackIcon;

  bool get _hasAsset => assetPath?.trim().isNotEmpty ?? false;
  bool get _hasNetworkUrl => networkUrl?.trim().isNotEmpty ?? false;

  @override
  Widget build(BuildContext context) {
    final Widget image;

    if (_hasAsset) {
      image = Image.asset(
        assetPath!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            _FallbackImage(width: width, height: height, icon: fallbackIcon),
      );
    } else if (_hasNetworkUrl) {
      image = Image.network(
        networkUrl!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            _FallbackImage(width: width, height: height, icon: fallbackIcon),
      );
    } else {
      image = _FallbackImage(width: width, height: height, icon: fallbackIcon);
    }

    if (borderRadius == null) {
      return image;
    }

    return ClipRRect(borderRadius: borderRadius!, child: image);
  }
}

class _FallbackImage extends StatelessWidget {
  const _FallbackImage({
    required this.width,
    required this.height,
    required this.icon,
  });

  final double? width;
  final double? height;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: Icon(icon, color: AppColors.secondaryText, size: 28.r),
    );
  }
}
