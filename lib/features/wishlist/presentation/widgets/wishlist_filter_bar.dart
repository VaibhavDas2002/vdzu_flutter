import 'package:material_ui/material_ui.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_filter.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';

/// Filter and sort controls for wishlist items (status, category, priority, sort).
class WishlistFilterBar extends StatelessWidget {
  const WishlistFilterBar({
    super.key,
    required this.filter,
    required this.categories,
    required this.onStatusChanged,
    required this.onCategoryChanged,
    required this.onPriorityChanged,
    required this.onSortChanged,
    required this.onReset,
  });

  final WishlistFilterState filter;
  final List<String> categories;
  final ValueChanged<WishlistStatusFilter> onStatusChanged;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<WishlistPriority?> onPriorityChanged;
  final ValueChanged<WishlistSortBy> onSortChanged;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final hasCustomFilter =
        filter.category != null ||
        filter.priority != null ||
        filter.searchQuery.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<WishlistStatusFilter>(
          segments: [
            for (final status in WishlistStatusFilter.values)
              ButtonSegment(value: status, label: Text(status.label)),
          ],
          selected: {filter.status},
          onSelectionChanged: (selected) => onStatusChanged(selected.first),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              PopupMenuButton<WishlistSortBy>(
                initialValue: filter.sortBy,
                onSelected: onSortChanged,
                itemBuilder: (context) => [
                  for (final sort in WishlistSortBy.values)
                    PopupMenuItem(value: sort, child: Text(sort.label)),
                ],
                child: Chip(
                  avatar: const Icon(Icons.sort_rounded, size: 18),
                  label: Text('Sort: ${filter.sortBy.label}'),
                ),
              ),
              const SizedBox(width: 8),
              PopupMenuButton<WishlistPriority?>(
                onSelected: onPriorityChanged,
                itemBuilder: (context) => [
                  const PopupMenuItem<WishlistPriority?>(
                    value: null,
                    child: Text('All Priorities'),
                  ),
                  for (final priority in WishlistPriority.values)
                    PopupMenuItem<WishlistPriority?>(
                      value: priority,
                      child: Text(priority.label),
                    ),
                ],
                child: FilterChip(
                  selected: filter.priority != null,
                  label: Text(
                    filter.priority != null
                        ? 'Priority: ${filter.priority!.label}'
                        : 'Priority',
                  ),
                  onSelected: null,
                ),
              ),
              if (categories.isNotEmpty) ...[
                const SizedBox(width: 8),
                PopupMenuButton<String?>(
                  onSelected: onCategoryChanged,
                  itemBuilder: (context) => [
                    const PopupMenuItem<String?>(
                      value: null,
                      child: Text('All Categories'),
                    ),
                    for (final category in categories)
                      PopupMenuItem<String?>(
                        value: category,
                        child: Text(category),
                      ),
                  ],
                  child: FilterChip(
                    selected: filter.category != null,
                    label: Text(filter.category ?? 'Category'),
                    onSelected: null,
                  ),
                ),
              ],
              if (hasCustomFilter) ...[
                const SizedBox(width: 8),
                ActionChip(
                  avatar: const Icon(Icons.clear_rounded, size: 16),
                  label: const Text('Clear'),
                  onPressed: onReset,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
