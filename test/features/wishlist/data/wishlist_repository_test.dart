import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vdzu/core/errors/app_exception.dart';
import 'package:vdzu/features/wishlist/data/wishlist_repository.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';

class _MockWishlistDataSource extends Mock implements WishlistDataSource {}

void main() {
  late _MockWishlistDataSource dataSource;
  late WishlistRepository repository;

  setUpAll(() {
    registerFallbackValue(
      WishlistItem(
        id: 'fallback',
        title: 'Fallback',
        createdAt: DateTime(2026, 1, 1),
      ),
    );
  });

  setUp(() {
    dataSource = _MockWishlistDataSource();
    repository = WishlistRepository(dataSource);
  });

  group('WishlistRepository', () {
    test('upsertItem validates blank title and negative price', () async {
      await expectLater(
        repository.upsertItem(
          'uid-1',
          title: '   ',
          storeName: 'Amazon',
          price: 100,
          currency: 'INR',
          priority: WishlistPriority.medium,
          category: 'Electronics',
        ),
        throwsA(isA<ValidationException>()),
      );

      await expectLater(
        repository.upsertItem(
          'uid-1',
          title: 'Lamp',
          storeName: 'IKEA',
          price: -5,
          currency: 'INR',
          priority: WishlistPriority.low,
          category: 'Home',
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('upsertItem normalizes fields and persists under user uid', () async {
      when(() => dataSource.saveItem(any(), any())).thenAnswer((_) async {});

      final saved = await repository.upsertItem(
        'uid-1',
        title: '  Desk Mat  ',
        storeName: '  Logitech ',
        productUrl: '  https://example.com/mat ',
        price: 1499,
        currency: 'inr',
        priority: WishlistPriority.high,
        category: '',
      );

      expect(saved.title, 'Desk Mat');
      expect(saved.storeName, 'Logitech');
      expect(saved.currency, 'INR');
      expect(saved.category, 'Other');
      expect(saved.productUrl, 'https://example.com/mat');
      verify(() => dataSource.saveItem('uid-1', any())).called(1);
    });

    test('requires non-empty uid for mutations', () async {
      await expectLater(
        repository.togglePurchased('', 'item-1', isPurchased: true),
        throwsA(isA<AuthException>()),
      );
    });
  });
}
