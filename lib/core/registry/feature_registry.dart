import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/registry/feature_module.dart';
import 'package:vdzu/features/cycle_tracker/cycle_tracker_module.dart';
import 'package:vdzu/features/events/events_module.dart';
import 'package:vdzu/features/wishlist/wishlist_module.dart';

part 'feature_registry.g.dart';

/// Central feature registration list.
///
/// To add a 4th, 5th, or 6th feature later, create `lib/features/<name>/`
/// implementing [FeatureModule] and append an instance to this list.
const List<FeatureModule> defaultRegisteredFeatureModules = <FeatureModule>[
  WishlistModule(),
  CycleTrackerModule(),
  EventsModule(),
];

/// Provides ordered access to all active [FeatureModule] plugins.
class FeatureRegistry {
  FeatureRegistry(List<FeatureModule> modules)
    : _modules = List<FeatureModule>.unmodifiable(
        [...modules]..sort((a, b) => a.navOrder.compareTo(b.navOrder)),
      );

  final List<FeatureModule> _modules;

  List<FeatureModule> get allModules => _modules;

  List<FeatureModule> get navigationModules =>
      _modules.where((m) => m.showInNavigation).toList(growable: false);

  List<RouteBase> get nonNavigationRoutes => _modules
      .where((m) => !m.showInNavigation)
      .expand((m) => m.buildRoutes())
      .toList(growable: false);

  FeatureModule? byId(String id) {
    for (final module in _modules) {
      if (module.id == id) return module;
    }
    return null;
  }
}

@Riverpod(keepAlive: true)
FeatureRegistry featureRegistry(Ref ref) {
  return FeatureRegistry(defaultRegisteredFeatureModules);
}
