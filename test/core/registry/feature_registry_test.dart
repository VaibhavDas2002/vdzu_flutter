import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/registry/feature_module.dart';
import 'package:vdzu/core/registry/feature_registry.dart';

class _StubModule extends FeatureModule {
  const _StubModule({
    required this.id,
    required this.navOrder,
    this.showInNavigation = true,
  });

  @override
  final String id;

  @override
  final int navOrder;

  @override
  final bool showInNavigation;

  @override
  String get title => id;

  @override
  String get subtitle => 'Stub $id';

  @override
  IconData get icon => Icons.star_outline;

  @override
  IconData get selectedIcon => Icons.star;

  @override
  String get baseRoute => '/$id';

  @override
  Color accentColor(ColorScheme colorScheme) => colorScheme.primary;

  @override
  List<RouteBase> buildRoutes() => [
    GoRoute(
      path: baseRoute,
      builder: (_, _) => const SizedBox.shrink(),
    ),
  ];

  @override
  Widget buildDashboardCard(BuildContext context, WidgetRef ref) {
    return const SizedBox.shrink();
  }
}

void main() {
  group('FeatureRegistry', () {
    test('sorts modules by navOrder ascending', () {
      final registry = FeatureRegistry(const [
        _StubModule(id: 'third', navOrder: 3),
        _StubModule(id: 'first', navOrder: 1),
        _StubModule(id: 'second', navOrder: 2),
      ]);

      expect(
        registry.allModules.map((m) => m.id).toList(),
        ['first', 'second', 'third'],
      );
    });

    test('separates navigationModules and nonNavigationRoutes cleanly', () {
      final registry = FeatureRegistry(const [
        _StubModule(id: 'nav', navOrder: 1, showInNavigation: true),
        _StubModule(id: 'hidden', navOrder: 2, showInNavigation: false),
      ]);

      expect(registry.navigationModules.map((m) => m.id).toList(), ['nav']);
      expect(registry.nonNavigationRoutes.length, 1);
      expect(registry.byId('hidden')?.id, 'hidden');
      expect(registry.byId('missing'), isNull);
    });

    test('defaultRegisteredFeatureModules contains wishlist, cycle_tracker, and events in order', () {
      final registry = FeatureRegistry(defaultRegisteredFeatureModules);

      expect(
        registry.allModules.map((m) => m.id).toList(),
        ['wishlist', 'cycle_tracker', 'events'],
      );
      expect(registry.navigationModules.length, 3);
    });
  });
}
