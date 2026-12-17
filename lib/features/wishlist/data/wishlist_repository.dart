import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:vdzu/core/constants/firestore_paths.dart';
import 'package:vdzu/core/errors/app_exception.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';

/// Persistence boundary for user-scoped wishlist items.
abstract interface class WishlistDataSource {
  Stream<List<WishlistItem>> watchItems(String uid);
  Future<void> saveItem(String uid, WishlistItem item);
  Future<void> setPurchased(String uid, String itemId, {required bool isPurchased});
  Future<void> deleteItem(String uid, String itemId);
}

/// Firestore implementation scoped strictly to `users/{uid}/wishlist/{itemId}`.
class FirestoreWishlistDataSource implements WishlistDataSource {
  FirestoreWishlistDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _collection(String uid) {
    return _firestore.collection(FirestorePaths.wishlistCollection(uid));
  }

  @override
  Stream<List<WishlistItem>> watchItems(String uid) {
    return _collection(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => WishlistItem.fromJson({
                  ...doc.data(),
                  'id': doc.id,
                }),
              )
              .toList(growable: false),
        );
  }

  @override
  Future<void> saveItem(String uid, WishlistItem item) async {
    final json = item.toJson()..remove('id');
    await _collection(uid).doc(item.id).set(json, SetOptions(merge: true));
  }

  @override
  Future<void> setPurchased(
    String uid,
    String itemId, {
    required bool isPurchased,
  }) async {
    await _collection(uid).doc(itemId).update({
      'isPurchased': isPurchased,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  @override
  Future<void> deleteItem(String uid, String itemId) async {
    await _collection(uid).doc(itemId).delete();
  }
}

/// Repository enforcing validation and typed errors for wishlist operations.
class WishlistRepository {
  WishlistRepository(this._dataSource, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final WishlistDataSource _dataSource;
  final Uuid _uuid;

  Stream<List<WishlistItem>> watchItems(String uid) {
    if (uid.trim().isEmpty) {
      return const Stream.empty();
    }
    return _dataSource.watchItems(uid);
  }

  Future<WishlistItem> upsertItem(
    String uid, {
    String? existingId,
    required String title,
    required String storeName,
    String? productUrl,
    required double price,
    required String currency,
    required WishlistPriority priority,
    required String category,
    String? notes,
    String? imageUrl,
    bool isPurchased = false,
    DateTime? createdAt,
  }) async {
    _requireUid(uid);
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw const ValidationException('Item title is required.');
    }
    if (price < 0 || price.isNaN || price.isInfinite) {
      throw const ValidationException('Price must be zero or greater.');
    }

    final now = DateTime.now();
    final item = WishlistItem(
      id: (existingId != null && existingId.trim().isNotEmpty)
          ? existingId
          : _uuid.v4(),
      title: trimmedTitle,
      storeName: storeName.trim(),
      productUrl: _normalizeOptional(productUrl),
      price: price,
      currency: currency.trim().toUpperCase(),
      priority: priority,
      category: category.trim().isEmpty ? 'Other' : category.trim(),
      notes: _normalizeOptional(notes),
      imageUrl: _normalizeOptional(imageUrl),
      isPurchased: isPurchased,
      createdAt: createdAt ?? now,
      updatedAt: now,
    );

    try {
      await _dataSource.saveItem(uid, item);
      return item;
    } catch (error) {
      throw StorageException('Failed to save wishlist item.', error);
    }
  }

  Future<void> togglePurchased(
    String uid,
    String itemId, {
    required bool isPurchased,
  }) async {
    _requireUid(uid);
    try {
      await _dataSource.setPurchased(uid, itemId, isPurchased: isPurchased);
    } catch (error) {
      throw StorageException('Failed to update purchase status.', error);
    }
  }

  Future<void> deleteItem(String uid, String itemId) async {
    _requireUid(uid);
    try {
      await _dataSource.deleteItem(uid, itemId);
    } catch (error) {
      throw StorageException('Failed to delete wishlist item.', error);
    }
  }

  void _requireUid(String uid) {
    if (uid.trim().isEmpty) {
      throw const AuthException('You must be signed in to modify wishlist items.');
    }
  }

  String? _normalizeOptional(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
