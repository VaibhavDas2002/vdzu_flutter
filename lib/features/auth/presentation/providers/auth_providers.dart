import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/services/notification_service.dart';
import 'package:vdzu/features/auth/data/auth_repository.dart';
import 'package:vdzu/features/auth/domain/app_user.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  return AuthRepository();
}

@Riverpod(keepAlive: true)
Stream<AppUser?> authStateChanges(Ref ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
}

@riverpod
AppUser? currentUser(Ref ref) {
  return ref.watch(authStateChangesProvider).value ??
      ref.read(authRepositoryProvider).currentUser;
}

@riverpod
class CalendarPermissionController extends _$CalendarPermissionController {
  @override
  Future<CalendarPermissionStatus> build() async {
    final user = ref.watch(authStateChangesProvider).value;
    if (user == null) return CalendarPermissionStatus.needsPermission;

    final granted = await ref
        .read(authRepositoryProvider)
        .hasCalendarPermission();
    return granted
        ? CalendarPermissionStatus.connected
        : CalendarPermissionStatus.needsPermission;
  }

  Future<bool> requestOrRefresh() async {
    state = const AsyncValue.loading();
    try {
      await ref.read(authRepositoryProvider).requestCalendarPermission();
      if (!ref.mounted) return false;
      state = const AsyncValue.data(CalendarPermissionStatus.connected);
      return true;
    } catch (error, stackTrace) {
      if (!ref.mounted) return false;
      state = AsyncValue.error(error, stackTrace);
      return false;
    }
  }
}

@riverpod
class AuthController extends _$AuthController {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<bool> signInWithGoogle() async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).signInWithGoogle(),
    );
    if (!ref.mounted) return false;
    state = result.whenData((_) {});
    ref.invalidate(calendarPermissionControllerProvider);
    return !result.hasError;
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref.read(notificationServiceProvider).cancelAll();
      await ref.read(authRepositoryProvider).signOut();
    });
    if (!ref.mounted) return;
    state = result;
  }
}
