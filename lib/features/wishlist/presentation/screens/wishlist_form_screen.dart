import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/extensions/context_extensions.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';
import 'package:vdzu/features/wishlist/presentation/providers/wishlist_providers.dart';

/// Add or edit form for a [WishlistItem].
class WishlistFormScreen extends ConsumerStatefulWidget {
  const WishlistFormScreen({super.key, this.existingItem});

  final WishlistItem? existingItem;

  @override
  ConsumerState<WishlistFormScreen> createState() => _WishlistFormScreenState();
}

class _WishlistFormScreenState extends ConsumerState<WishlistFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleCtrl;
  late final TextEditingController _storeCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _urlCtrl;
  late final TextEditingController _imageCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _notesCtrl;

  late String _currency;
  late WishlistPriority _priority;
  late bool _isPurchased;
  bool _saving = false;

  bool get _isEditing => widget.existingItem != null;

  @override
  void initState() {
    super.initState();
    final item = widget.existingItem;
    _titleCtrl = TextEditingController(text: item?.title ?? '');
    _storeCtrl = TextEditingController(text: item?.storeName ?? '');
    _priceCtrl = TextEditingController(
      text: item != null && item.price > 0 ? item.price.toString() : '',
    );
    _urlCtrl = TextEditingController(text: item?.productUrl ?? '');
    _imageCtrl = TextEditingController(text: item?.imageUrl ?? '');
    _categoryCtrl = TextEditingController(
      text: item?.category ?? AppConstants.wishlistCategories.first,
    );
    _notesCtrl = TextEditingController(text: item?.notes ?? '');
    _currency = item?.currency ?? AppConstants.defaultCurrency;
    _priority = item?.priority ?? WishlistPriority.medium;
    _isPurchased = item?.isPurchased ?? false;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _storeCtrl.dispose();
    _priceCtrl.dispose();
    _urlCtrl.dispose();
    _imageCtrl.dispose();
    _categoryCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final user = ref.read(currentUserProvider);
    if (user == null) {
      context.showSnackBar('Sign in required to save items.', isError: true);
      return;
    }

    setState(() => _saving = true);
    try {
      final parsedPrice = double.tryParse(_priceCtrl.text.trim()) ?? 0.0;
      await ref.read(wishlistRepositoryProvider).upsertItem(
        user.uid,
        existingId: widget.existingItem?.id,
        title: _titleCtrl.text,
        storeName: _storeCtrl.text,
        productUrl: _urlCtrl.text,
        price: parsedPrice,
        currency: _currency,
        priority: _priority,
        category: _categoryCtrl.text,
        notes: _notesCtrl.text,
        imageUrl: _imageCtrl.text,
        isPurchased: _isPurchased,
        createdAt: widget.existingItem?.createdAt,
      );
      if (!mounted) return;
      context.pop();
    } catch (err) {
      if (!mounted) return;
      context.showSnackBar(err.toString(), isError: true);
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Wishlist Item' : 'Add Wishlist Item'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Item Title *',
                hintText: 'e.g., Sony WH-1000XM5',
              ),
              validator: (val) =>
                  (val == null || val.trim().isEmpty) ? 'Title is required' : null,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _priceCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Price',
                      hintText: '0.00',
                    ),
                    validator: (val) {
                      final trimmed = val?.trim() ?? '';
                      if (trimmed.isEmpty) return null;
                      final parsed = double.tryParse(trimmed);
                      if (parsed == null || parsed < 0) {
                        return 'Enter valid price';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _currency,
                    decoration: const InputDecoration(labelText: 'Currency'),
                    items: [
                      for (final code in AppConstants.supportedCurrencies)
                        DropdownMenuItem(value: code, child: Text(code)),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _currency = value);
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _storeCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Store Name',
                hintText: 'e.g., Amazon, Flipkart, Apple Store',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _urlCtrl,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'Product URL (optional)',
                hintText: 'https://...',
                prefixIcon: Icon(Icons.link_rounded),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _imageCtrl,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'Image URL (optional)',
                hintText: 'https://...',
                prefixIcon: Icon(Icons.image_outlined),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Priority',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<WishlistPriority>(
              segments: [
                for (final priority in WishlistPriority.values)
                  ButtonSegment(value: priority, label: Text(priority.label)),
              ],
              selected: {_priority},
              onSelectionChanged: (selected) {
                setState(() => _priority = selected.first);
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _categoryCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Category',
                hintText: 'Select below or enter custom category',
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final preset in AppConstants.wishlistCategories)
                  ChoiceChip(
                    label: Text(preset),
                    selected: _categoryCtrl.text.trim() == preset,
                    onSelected: (_) {
                      setState(() => _categoryCtrl.text = preset);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesCtrl,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                hintText: 'Color, size, promo reminder...',
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Already Purchased'),
              value: _isPurchased,
              onChanged: (val) => setState(() => _isPurchased = val),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _saving ? null : _submit,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(_isEditing ? 'Save Changes' : 'Add to Wishlist'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
