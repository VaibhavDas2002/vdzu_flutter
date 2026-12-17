import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/utils/json_converters.dart';

part 'wishlist_item.freezed.dart';
part 'wishlist_item.g.dart';

enum WishlistPriority {
  @JsonValue('low')
  low('Low', 1),
  @JsonValue('medium')
  medium('Medium', 2),
  @JsonValue('high')
  high('High', 3);

  const WishlistPriority(this.label, this.rank);

  final String label;
  final int rank;
}

@freezed
abstract class WishlistItem with _$WishlistItem {
  const factory WishlistItem({
    required String id,
    required String title,
    @Default('') String storeName,
    String? productUrl,
    @Default(0.0) double price,
    @Default(AppConstants.defaultCurrency) String currency,
    @Default(WishlistPriority.medium) WishlistPriority priority,
    @Default('Other') String category,
    String? notes,
    String? imageUrl,
    @Default(false) bool isPurchased,
    @TimestampConverter() required DateTime createdAt,
    @NullableTimestampConverter() DateTime? updatedAt,
  }) = _WishlistItem;

  factory WishlistItem.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemFromJson(json);
}
