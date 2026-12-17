import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/registry/feature_module.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';
import 'package:vdzu/features/cycle_tracker/presentation/screens/cycle_profile_form_screen.dart';
import 'package:vdzu/features/cycle_tracker/presentation/screens/cycle_tracker_screen.dart';
import 'package:vdzu/features/cycle_tracker/presentation/widgets/cycle_bento_card.dart';

/// FeatureModule plugin registration for the Multi-Person Period & Cycle Tracker.
class CycleTrackerModule extends FeatureModule {
  const CycleTrackerModule();

  @override
  String get id => 'cycle_tracker';

  @override
  String get title => 'Cycle';

  @override
  String get subtitle => 'Multi-profile period logs, phases, and predictions';

  @override
  IconData get icon => Icons.water_drop_outlined;

  @override
  IconData get selectedIcon => Icons.water_drop_rounded;

  @override
  String get baseRoute => '/cycle';

  @override
  int get navOrder => 20;

  @override
  Color accentColor(ColorScheme colorScheme) => AppColors.cycleAccent;

  @override
  List<RouteBase> buildRoutes() => [
    GoRoute(
      path: baseRoute,
      name: 'cycle',
      builder: (context, state) => const CycleTrackerScreen(),
      routes: [
        GoRoute(
          path: 'profile/add',
          name: 'cycle_profile_add',
          builder: (context, state) => const CycleProfileFormScreen(),
        ),
        GoRoute(
          path: 'profile/edit/:profileId',
          name: 'cycle_profile_edit',
          builder: (context, state) {
            final profile = state.extra is CycleProfile
                ? state.extra as CycleProfile
                : null;
            return CycleProfileFormScreen(existingProfile: profile);
          },
        ),
      ],
    ),
  ];

  @override
  Widget buildDashboardCard(BuildContext context, WidgetRef ref) {
    return const CycleBentoCard();
  }
}
