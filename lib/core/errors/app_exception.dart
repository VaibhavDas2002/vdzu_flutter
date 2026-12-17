/// Base typed exception for domain and repository failures across VDZU.
sealed class AppException implements Exception {
  const AppException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

final class AuthException extends AppException {
  const AuthException(super.message, [super.cause]);
}

final class CalendarPermissionException extends AppException {
  const CalendarPermissionException(super.message, [super.cause]);
}

final class CalendarSyncException extends AppException {
  const CalendarSyncException(super.message, [super.cause]);
}

final class StorageException extends AppException {
  const StorageException(super.message, [super.cause]);
}

final class ValidationException extends AppException {
  const ValidationException(super.message, [super.cause]);
}
