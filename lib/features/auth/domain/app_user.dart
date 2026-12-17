import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

/// Immutable domain representation of the signed-in Firebase/Google user.
@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String uid,
    required String email,
    String? displayName,
    String? photoUrl,
  }) = _AppUser;
}

/// Represents the current Google Calendar OAuth authorization status.
enum CalendarPermissionStatus {
  checking,
  connected,
  needsPermission,
}
