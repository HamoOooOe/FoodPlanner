import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes_utils.dart';

class ExpandableListSection<T> extends StatefulWidget {
  const ExpandableListSection({
    super.key,
    required this.items,
    required this.emptyMessage,
    required this.itemBuilder,
    this.collapsedCount = 4,
  });

  final List<T> items;
  final String emptyMessage;
  final int collapsedCount;
  final Widget Function(BuildContext context, int index, T item) itemBuilder;

  @override
  State<ExpandableListSection<T>> createState() =>
      _ExpandableListSectionState<T>();
}

class _ExpandableListSectionState<T> extends State<ExpandableListSection<T>> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return Text(widget.emptyMessage);
    }

    final collapsible = widget.items.length > widget.collapsedCount;
    final shownItems = (_expanded || !collapsible)
        ? widget.items
        : widget.items.take(widget.collapsedCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < shownItems.length; i++)
          widget.itemBuilder(context, i, shownItems[i]),
        if (collapsible)
          TextButton.icon(
            style: TextButton.styleFrom(
              minimumSize: const Size(0, AppSpacing.minTarget),
            ),
            onPressed: () => setState(() => _expanded = !_expanded),
            icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more),
            label: Text(
              _expanded ? 'See less' : 'See more (${widget.items.length})',
            ),
          ),
      ],
    );
  }
}
