import 'package:flutter/material.dart';

import '../constants/app_sizes_utils.dart';
import '../theme/app_theme.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Material(
        color: scheme.errorContainer,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSizesUtils.sizeW(AppSpacing.lg),
              vertical: AppSizesUtils.sizeH(AppSpacing.sm),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.wifi_off,
                  size: AppSizesUtils.radius(18),
                  color: scheme.onErrorContainer,
                ),
                SizedBox(width: AppSizesUtils.sizeW(AppSpacing.sm)),
                Expanded(
                  child: Text(
                    'You are offline. Favorites are still available.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onErrorContainer,
                          fontSize: AppSizesUtils.fontSize(12),
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
