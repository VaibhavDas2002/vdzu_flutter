import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/registry/feature_registry.dart';
import 'package:vdzu/core/router/route_names.dart';
import 'package:vdzu/core/widgets/app_shell.dart';
import 'package:vdzu/features/auth/domain/app_user.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';
import 'package:vdzu/features/auth/presentation/screens/login_screen.dart';
import 'package:vdzu/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:vdzu/features/settings/presentation/screens/settings_screen.dart';

part 'app_router.g.dart';

/// Bridges a [Stream] into a [Listenable] for [GoRouter.refreshListenable].
class _StreamListenable extends ChangeNotifier {
  _StreamListenable(Stream<AppUser?> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<AppUser?> _subscription;

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final authRepo = ref.watch(authRepositoryProvider);
  final registry = ref.watch(featureRegistryProvider);
  final refreshListenable = _StreamListenable(authRepo.authStateChanges());

  ref.onDispose(refreshListenable.dispose);

  final router = GoRouter(
    initialLocation: RouteNames.homePath,
    refreshListenable: refreshListenable,
    redirect: (context, state) {
      final isSignedIn = authRepo.currentUser != null;
      final isOnLogin = state.matchedLocation == RouteNames.loginPath;

      if (!isSignedIn && !isOnLogin) {
        return RouteNames.loginPath;
      }
      if (isSignedIn && isOnLogin) {
        return RouteNames.homePath;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: RouteNames.loginPath,
        name: RouteNames.loginName,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.settingsPath,
        name: RouteNames.settingsName,
        builder: (context, state) => const SettingsScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.homePath,
                name: RouteNames.homeName,
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          for (final module in registry.navigationModules)
            StatefulShellBranch(routes: module.buildRoutes()),
        ],
      ),
      ...registry.nonNavigationRoutes,
    ],
  );

  ref.onDispose(router.dispose);
  return router;
}
