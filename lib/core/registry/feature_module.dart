import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Contract every top-level feature in VDZU implements so it plugs into
/// navigation, routing, and the Home Bento Dashboard without modifying core UI.
abstract class FeatureModule {
  const FeatureModule();

  /// Unique machine identifier (e.g. `'wishlist'`, `'cycle_tracker'`).
  String get id;

  /// Short label shown in bottom navigation / rail and headers.
  String get title;

  /// Concise description used on module discovery surfaces.
  String get subtitle;

  IconData get icon;
  IconData get selectedIcon;

  /// Root GoRouter path for this feature (e.g. `'/wishlist'`).
  String get baseRoute;

  /// Ascending display order across navigation and dashboard Bento cards.
  int get navOrder;

  /// Whether this module gets a dedicated slot in the primary nav bar/rail.
  bool get showInNavigation => true;

  Color accentColor(ColorScheme colorScheme);

  /// Declarative GoRouter routes owned by this feature module.
  List<RouteBase> buildRoutes();

  /// Summary Bento card rendered dynamically on the Home Dashboard.
  Widget buildDashboardCard(BuildContext context, WidgetRef ref);
}
