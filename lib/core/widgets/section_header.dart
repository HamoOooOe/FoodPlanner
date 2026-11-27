import 'package:flutter/material.dart';

import '../constants/app_sizes_utils.dart';
import '../theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          AppSizesUtils.sizeW(AppSpacing.lg),
          AppSizesUtils.sizeH(AppSpacing.lg),
          AppSizesUtils.sizeW(AppSpacing.lg),
          AppSizesUtils.sizeH(AppSpacing.sm),
        ),
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: AppSizesUtils.fontSize(22),
                      ),
                ),
              ),
            ),
            ?trailing,
          ],
        ),
      );
}
