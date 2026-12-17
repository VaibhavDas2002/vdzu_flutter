import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/registry/feature_registry.dart';
import 'package:vdzu/core/router/route_names.dart';
import 'package:vdzu/core/widgets/empty_state_view.dart';
import 'package:vdzu/core/widgets/vdzu_logo.dart';
import 'package:vdzu/features/auth/domain/app_user.dart';
import 'package:vdzu/features/auth/presentation/providers/auth_providers.dart';

/// Modular Home Dashboard rendering a responsive Bento grid from [FeatureRegistry].
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final modules = ref.watch(featureRegistryProvider).allModules;
    final calendarPerm = ref.watch(calendarPermissionControllerProvider).value;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final greeting = _greetingForHour(DateTime.now().hour);
    final firstName = _extractFirstName(user?.displayName, user?.email);

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            VdzuLogo(size: 30, borderRadius: 9),
            SizedBox(width: 10),
            Text(
              AppConstants.appName,
              style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.8),
            ),
          ],
        ),
        actions: [
          if (calendarPerm == CalendarPermissionStatus.needsPermission)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: ActionChip(
                avatar: Icon(
                  Icons.sync_problem_rounded,
                  size: 16,
                  color: colorScheme.error,
                ),
                label: const Text('Connect Calendar'),
                onPressed: () => context.push(RouteNames.settingsPath),
              ),
            ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push(RouteNames.settingsPath),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$greeting, $firstName',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('EEEE, MMM d').format(DateTime.now()),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (modules.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyStateView(
                icon: Icons.widgets_outlined,
                title: 'No modules registered yet',
                subtitle:
                    'Register FeatureModule implementations in FeatureRegistry to display them here.',
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
              sliver: SliverLayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.crossAxisExtent;
                  final columns = width >= 960
                      ? 3
                      : width >= 600
                      ? 2
                      : 1;

                  if (columns == 1) {
                    return SliverList.separated(
                      itemCount: modules.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (context, index) =>
                          modules[index].buildDashboardCard(context, ref),
                    );
                  }

                  final rows = <List<Widget>>[];
                  for (var i = 0; i < modules.length; i += columns) {
                    final slice = modules.sublist(
                      i,
                      (i + columns).clamp(0, modules.length),
                    );
                    rows.add(
                      slice
                          .map((m) => m.buildDashboardCard(context, ref))
                          .toList(),
                    );
                  }

                  return SliverList.separated(
                    itemCount: rows.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, rowIndex) {
                      final rowCards = rows[rowIndex];
                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var c = 0; c < columns; c++) ...[
                              if (c > 0) const SizedBox(width: 14),
                              Expanded(
                                child: c < rowCards.length
                                    ? rowCards[c]
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  String _greetingForHour(int hour) {
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _extractFirstName(String? displayName, String? email) {
    final trimmed = displayName?.trim() ?? '';
    if (trimmed.isNotEmpty) {
      return trimmed.split(RegExp(r'\s+')).first;
    }
    if (email != null && email.contains('@')) {
      return email.split('@').first;
    }
    return 'there';
  }
}
