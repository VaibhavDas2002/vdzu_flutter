import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/utils/currency_formatter.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';

/// Individual wishlist item card with quick link launch and purchase toggle.
class WishlistItemTile extends StatelessWidget {
  const WishlistItemTile({
    super.key,
    required this.item,
    required this.onTap,
    required this.onTogglePurchased,
    required this.onDelete,
    this.onLaunchUrl,
  });

  final WishlistItem item;
  final VoidCallback onTap;
  final ValueChanged<bool> onTogglePurchased;
  final VoidCallback onDelete;
  final VoidCallback? onLaunchUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final priorityColor = switch (item.priority) {
      WishlistPriority.high => colorScheme.error,
      WishlistPriority.medium => colorScheme.tertiary,
      WishlistPriority.low => colorScheme.secondary,
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ItemThumbnail(imageUrl: item.imageUrl),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              decoration: item.isPurchased
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          CurrencyFormatter.format(item.price, item.currency),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _BadgeChip(
                          label: item.priority.label,
                          color: priorityColor,
                        ),
                        _BadgeChip(
                          label: item.category,
                          color: colorScheme.primary,
                        ),
                        if (item.storeName.isNotEmpty)
                          Text(
                            item.storeName,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                    if (item.notes != null && item.notes!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.notes!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        FilterChip(
                          visualDensity: VisualDensity.compact,
                          selected: item.isPurchased,
                          label: Text(
                            item.isPurchased ? 'Purchased' : 'Mark Bought',
                          ),
                          onSelected: onTogglePurchased,
                        ),
                        const Spacer(),
                        if (onLaunchUrl != null)
                          IconButton(
                            tooltip: 'Open product link',
                            onPressed: onLaunchUrl,
                            icon: const Icon(Icons.open_in_new_rounded),
                          ),
                        IconButton(
                          tooltip: 'Delete item',
                          onPressed: onDelete,
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: colorScheme.error,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemThumbnail extends StatelessWidget {
  const _ItemThumbnail({this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasUrl = imageUrl != null && imageUrl!.trim().isNotEmpty;

    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: hasUrl
          ? Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Icon(
                Icons.shopping_bag_outlined,
                color: colorScheme.onSurfaceVariant,
              ),
            )
          : Icon(
              Icons.shopping_bag_outlined,
              color: colorScheme.onSurfaceVariant,
            ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
