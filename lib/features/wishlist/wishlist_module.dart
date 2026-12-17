import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/registry/feature_module.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';
import 'package:vdzu/features/wishlist/presentation/screens/wishlist_form_screen.dart';
import 'package:vdzu/features/wishlist/presentation/screens/wishlist_screen.dart';
import 'package:vdzu/features/wishlist/presentation/widgets/wishlist_bento_card.dart';

/// FeatureModule plugin registration for the Wishlist Tracker & Store.
class WishlistModule extends FeatureModule {
  const WishlistModule();

  @override
  String get id => 'wishlist';

  @override
  String get title => 'Wishlist';

  @override
  String get subtitle => 'Track desired items, priorities, and estimated totals';

  @override
  IconData get icon => Icons.shopping_bag_outlined;

  @override
  IconData get selectedIcon => Icons.shopping_bag_rounded;

  @override
  String get baseRoute => '/wishlist';

  @override
  int get navOrder => 10;

  @override
  Color accentColor(ColorScheme colorScheme) => AppColors.wishlistAccent;

  @override
  List<RouteBase> buildRoutes() => [
    GoRoute(
      path: baseRoute,
      name: 'wishlist',
      builder: (context, state) => const WishlistScreen(),
      routes: [
        GoRoute(
          path: 'add',
          name: 'wishlist_add',
          builder: (context, state) => const WishlistFormScreen(),
        ),
        GoRoute(
          path: 'edit/:itemId',
          name: 'wishlist_edit',
          builder: (context, state) {
            final item = state.extra is WishlistItem
                ? state.extra as WishlistItem
                : null;
            return WishlistFormScreen(existingItem: item);
          },
        ),
      ],
    ),
  ];

  @override
  Widget buildDashboardCard(BuildContext context, WidgetRef ref) {
    return const WishlistBentoCard();
  }
}
