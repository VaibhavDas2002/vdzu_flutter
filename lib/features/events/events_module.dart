import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/registry/feature_module.dart';
import 'package:vdzu/core/theme/app_colors.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/events/presentation/screens/event_form_screen.dart';
import 'package:vdzu/features/events/presentation/screens/events_screen.dart';
import 'package:vdzu/features/events/presentation/widgets/events_bento_card.dart';

/// FeatureModule plugin registration for Birthdays & Events + Google Calendar Sync.
class EventsModule extends FeatureModule {
  const EventsModule();

  @override
  String get id => 'events';

  @override
  String get title => 'Events';

  @override
  String get subtitle =>
      'Birthdays, anniversaries, live countdowns, and Calendar sync';

  @override
  IconData get icon => Icons.celebration_outlined;

  @override
  IconData get selectedIcon => Icons.celebration_rounded;

  @override
  String get baseRoute => '/events';

  @override
  int get navOrder => 30;

  @override
  Color accentColor(ColorScheme colorScheme) => AppColors.eventsAccent;

  @override
  List<RouteBase> buildRoutes() => [
    GoRoute(
      path: baseRoute,
      name: 'events',
      builder: (context, state) => const EventsScreen(),
      routes: [
        GoRoute(
          path: 'add',
          name: 'events_add',
          builder: (context, state) => const EventFormScreen(),
        ),
        GoRoute(
          path: 'edit/:eventId',
          name: 'events_edit',
          builder: (context, state) {
            final event = state.extra is TrackedEvent
                ? state.extra as TrackedEvent
                : null;
            return EventFormScreen(existingEvent: event);
          },
        ),
      ],
    ),
  ];

  @override
  Widget buildDashboardCard(BuildContext context, WidgetRef ref) {
    return const EventsBentoCard();
  }
}
