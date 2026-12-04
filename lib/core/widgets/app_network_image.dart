import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'skeleton.dart';

/// Image from the network with disk cache, placeholder and error fallback.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage(
    this.url, {
    super.key,
    this.fit = BoxFit.cover,
    this.cacheWidth,
    this.fallbackIcon = Icons.restaurant,
  });

  final String url;
  final BoxFit fit;
  final int? cacheWidth;
  final IconData fallbackIcon;

  /// Widget tests set this so no image is requested (no network, no cache DB).
  @visibleForTesting
  static bool offlineForTests = false;

  /// TheMealDB thumbnails accept `/small`, `/medium`, `/large` suffixes.
  static String sized(String url, String size) =>
      url.contains('themealdb.com') && url.endsWith('.jpg')
          ? '$url/$size'
          : url;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget fallback() => ColoredBox(
          color: scheme.surfaceContainerHighest,
          child:
              Center(child: Icon(fallbackIcon, color: scheme.onSurfaceVariant)),
        );
    if (url.isEmpty || offlineForTests) return fallback();
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      memCacheWidth: cacheWidth,
      fadeInDuration: const Duration(milliseconds: 200),
      placeholder: (_, _) => const Skeleton(),
      errorWidget: (_, _, _) => fallback(),
    );
  }
}
