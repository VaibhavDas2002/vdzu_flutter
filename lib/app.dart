import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/router/app_router.dart';
import 'package:vdzu/core/theme/app_theme.dart';
import 'package:vdzu/core/theme/theme_provider.dart';

/// Root Material Design 3 application widget wired to Riverpod and GoRouter.
class VdzuApp extends ConsumerWidget {
  const VdzuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeControllerProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
