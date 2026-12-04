import 'package:flutter/material.dart';
import 'package:food_planner/core/constants/app_sizes_utils.dart';
import 'package:food_planner/core/widgets/app_network_image.dart';
import 'package:food_planner/features/search/cubit/search_cubit.dart';

class SearchTile extends StatelessWidget {
  const SearchTile({
    super.key,
    required this.searchItem,
    required this.searchMode,
    required this.onTap,
  });

  final SearchItem searchItem;
  final SearchMode searchMode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData currentTheme = Theme.of(context);

    return Semantics(
      button: true,
      label: searchItem.name,
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Column(
            children: <Widget>[
              if (searchMode == SearchMode.countries &&
                  searchItem.flag != null)
                Expanded(
                  child: Center(
                    child: FittedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Text(
                          searchItem.flag ?? '',
                          style: const TextStyle(fontSize: 40),
                        ),
                      ),
                    ),
                  ),
                ),
              if (searchMode == SearchMode.countries &&
                  searchItem.flag == null)
                Expanded(
                  child: Center(
                    child: Icon(
                      Icons.public,
                      size: 40,
                      color: currentTheme.colorScheme.primary,
                    ),
                  ),
                ),
              if (searchMode == SearchMode.categories)
                Expanded(
                  child: Center(
                    child: AppNetworkImage(
                      searchItem.imageUrl,
                      fit: BoxFit.contain,
                      cacheWidth: 400,
                    ),
                  ),
                ),
              if (searchMode == SearchMode.ingredients)
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: AppNetworkImage(
                        searchItem.imageUrl,
                        fit: BoxFit.contain,
                        cacheWidth: 200,
                        fallbackIcon: Icons.eco,
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.sm,
                  0,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                child: Text(
                  searchItem.name,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: currentTheme.textTheme.labelLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}