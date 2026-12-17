// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishlistItem _$WishlistItemFromJson(Map<String, dynamic> json) =>
    _WishlistItem(
      id: json['id'] as String,
      title: json['title'] as String,
      storeName: json['storeName'] as String? ?? '',
      productUrl: json['productUrl'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] as String? ?? AppConstants.defaultCurrency,
      priority:
          $enumDecodeNullable(_$WishlistPriorityEnumMap, json['priority']) ??
          WishlistPriority.medium,
      category: json['category'] as String? ?? 'Other',
      notes: json['notes'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isPurchased: json['isPurchased'] as bool? ?? false,
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
      updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$WishlistItemToJson(
  _WishlistItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'storeName': instance.storeName,
  'productUrl': instance.productUrl,
  'price': instance.price,
  'currency': instance.currency,
  'priority': _$WishlistPriorityEnumMap[instance.priority]!,
  'category': instance.category,
  'notes': instance.notes,
  'imageUrl': instance.imageUrl,
  'isPurchased': instance.isPurchased,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
  'updatedAt': const NullableTimestampConverter().toJson(instance.updatedAt),
};

const _$WishlistPriorityEnumMap = {
  WishlistPriority.low: 'low',
  WishlistPriority.medium: 'medium',
  WishlistPriority.high: 'high',
};
