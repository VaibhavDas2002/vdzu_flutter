import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis_auth/googleapis_auth.dart' as gapis;
import 'package:vdzu/core/constants/oauth_scopes.dart';
import 'package:vdzu/core/errors/app_exception.dart';
import 'package:vdzu/features/auth/domain/app_user.dart';

/// Authenticated HTTP client paired with whether app-created calendar scope was granted.
class CalendarClientSession {
  const CalendarClientSession({
    required this.client,
    required this.canManageDedicatedCalendar,
  });

  final gapis.AuthClient client;
  final bool canManageDedicatedCalendar;
}

/// Encapsulates Firebase Auth and Google Sign-In v7 authentication + OAuth scopes.
class AuthRepository {
  AuthRepository({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  Future<void>? _initFuture;

  Future<void> ensureInitialized() {
    return _initFuture ??= _googleSignIn.initialize();
  }

  Stream<AppUser?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map(_mapFirebaseUser);
  }

  AppUser? get currentUser => _mapFirebaseUser(_firebaseAuth.currentUser);

  Future<AppUser> signInWithGoogle() async {
    await ensureInitialized();

    final GoogleSignInAccount googleUser;
    try {
      googleUser = await _googleSignIn.authenticate(
        scopeHint: OAuthScopes.calendarScopes,
      );
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) {
        throw const AuthException('Google Sign-In was cancelled.');
      }
      throw AuthException(
        error.description ?? 'Google Sign-In failed (${error.code.name}).',
        error,
      );
    } catch (error) {
      throw AuthException('Unable to complete Google Sign-In.', error);
    }

    final idToken = googleUser.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw const AuthException(
        'Missing Google ID token. Verify SHA-1/SHA-256 and Web Client ID setup in Firebase.',
      );
    }

    // Request Google Calendar authorization immediately during OAuth onboarding.
    // If declined, Firebase sign-in still succeeds and user can re-sync in Settings.
    final accessToken = await _tryAuthorizeCalendarToken(googleUser.authorizationClient);

    try {
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: accessToken,
      );
      final userCred = await _firebaseAuth.signInWithCredential(credential);
      final mapped = _mapFirebaseUser(userCred.user);
      if (mapped == null) {
        throw const AuthException('Firebase sign-in returned no user.');
      }
      return mapped;
    } on FirebaseAuthException catch (error) {
      throw AuthException(
        error.message ?? 'Firebase authentication failed (${error.code}).',
        error,
      );
    }
  }

  Future<bool> hasCalendarPermission() async {
    await ensureInitialized();
    try {
      final account = await _restoreGoogleAccount();
      final authClient =
          account?.authorizationClient ?? _googleSignIn.authorizationClient;
      final authz = await authClient.authorizationForScopes(
        OAuthScopes.calendarEventOnlyScopes,
      );
      return authz != null;
    } catch (_) {
      return false;
    }
  }

  /// Requests or refreshes Google Calendar OAuth permission interactively.
  Future<bool> requestCalendarPermission() async {
    await ensureInitialized();
    final session = await acquireCalendarClient(interactive: true);
    session.client.close();
    return true;
  }

  /// Acquires an authenticated [gapis.AuthClient] for Google Calendar API v3.
  Future<CalendarClientSession> acquireCalendarClient({
    bool interactive = true,
  }) async {
    await ensureInitialized();

    var account = await _restoreGoogleAccount();
    if (account == null && interactive) {
      try {
        account = await _googleSignIn.authenticate(
          scopeHint: OAuthScopes.calendarScopes,
        );
      } on GoogleSignInException catch (error) {
        if (error.code == GoogleSignInExceptionCode.canceled) {
          throw const CalendarPermissionException(
            'Google authorization was cancelled.',
          );
        }
        throw CalendarPermissionException(
          error.description ?? 'Unable to verify Google account.',
          error,
        );
      }
    }

    final authClient =
        account?.authorizationClient ?? _googleSignIn.authorizationClient;

    // 1. Check silent authorization with full calendar scopes first.
    final fullSilent = await authClient.authorizationForScopes(
      OAuthScopes.calendarScopes,
    );
    if (fullSilent != null) {
      return CalendarClientSession(
        client: fullSilent.authClient(scopes: OAuthScopes.calendarScopes),
        canManageDedicatedCalendar: true,
      );
    }

    // 2. Check silent authorization with events-only scope.
    final eventsSilent = await authClient.authorizationForScopes(
      OAuthScopes.calendarEventOnlyScopes,
    );
    if (eventsSilent != null && !interactive) {
      return CalendarClientSession(
        client: eventsSilent.authClient(
          scopes: OAuthScopes.calendarEventOnlyScopes,
        ),
        canManageDedicatedCalendar: false,
      );
    }

    if (!interactive) {
      throw const CalendarPermissionException(
        'Google Calendar permission is required. Please reconnect in Settings.',
      );
    }

    // 3. Interactive prompt for calendar scopes.
    try {
      final fullAuth = await authClient.authorizeScopes(
        OAuthScopes.calendarScopes,
      );
      return CalendarClientSession(
        client: fullAuth.authClient(scopes: OAuthScopes.calendarScopes),
        canManageDedicatedCalendar: true,
      );
    } on GoogleSignInException {
      try {
        final eventsOnlyAuth = await authClient.authorizeScopes(
          OAuthScopes.calendarEventOnlyScopes,
        );
        return CalendarClientSession(
          client: eventsOnlyAuth.authClient(
            scopes: OAuthScopes.calendarEventOnlyScopes,
          ),
          canManageDedicatedCalendar: false,
        );
      } on GoogleSignInException catch (error) {
        throw CalendarPermissionException(
          error.description ?? 'Google Calendar permission was not granted.',
          error,
        );
      }
    }
  }

  Future<void> signOut() async {
    await ensureInitialized();
    await Future.wait([
      _googleSignIn.signOut(),
      _firebaseAuth.signOut(),
    ]);
  }

  Future<GoogleSignInAccount?> _restoreGoogleAccount() async {
    try {
      final attempt = _googleSignIn.attemptLightweightAuthentication();
      if (attempt == null) return null;
      return await attempt;
    } catch (_) {
      return null;
    }
  }

  Future<String?> _tryAuthorizeCalendarToken(
    GoogleSignInAuthorizationClient client,
  ) async {
    try {
      final existing = await client.authorizationForScopes(
        OAuthScopes.calendarScopes,
      );
      if (existing != null) return existing.accessToken;
      final granted = await client.authorizeScopes(OAuthScopes.calendarScopes);
      return granted.accessToken;
    } catch (_) {
      try {
        final fallback = await client.authorizeScopes(
          OAuthScopes.calendarEventOnlyScopes,
        );
        return fallback.accessToken;
      } catch (_) {
        return null;
      }
    }
  }

  AppUser? _mapFirebaseUser(User? user) {
    if (user == null) return null;
    return AppUser(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }
}
