import 'package:flutter/material.dart';

import '../constants/app_sizes_utils.dart';
import '../theme/app_theme.dart';
import 'app_network_image.dart';

class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.onTap,
  });

  final String name;
  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      label: 'Category $name',
      child: InkWell(
        borderRadius: AppRadius.card,
        onTap: onTap,
        child: SizedBox(
          width: AppSizesUtils.sizeW(88),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: SizedBox(
                  width: AppSizesUtils.sizeW(64),
                  height: AppSizesUtils.sizeH(64),
                  child: ColoredBox(
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: AppNetworkImage(
                      imageUrl,
                      fit: BoxFit.contain,
                      cacheWidth: 192,
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSizesUtils.sizeH(AppSpacing.xs)),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontSize: AppSizesUtils.fontSize(12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
