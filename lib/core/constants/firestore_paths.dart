/// Centralized Firestore collection and document path builders.
///
/// Every query in VDZU must be scoped under `users/{uid}/...` to align with
/// strict Firestore Security Rules.
abstract final class FirestorePaths {
  static String userDoc(String uid) => 'users/$uid';

  static String wishlistCollection(String uid) => 'users/$uid/wishlist';
  static String wishlistItem(String uid, String itemId) =>
      'users/$uid/wishlist/$itemId';

  static String cycleProfilesCollection(String uid) =>
      'users/$uid/cycle_profiles';
  static String cycleProfile(String uid, String profileId) =>
      'users/$uid/cycle_profiles/$profileId';
  static String cycleLogsCollection(String uid, String profileId) =>
      'users/$uid/cycle_profiles/$profileId/logs';
  static String cycleLog(String uid, String profileId, String logId) =>
      'users/$uid/cycle_profiles/$profileId/logs/$logId';

  static String eventsCollection(String uid) => 'users/$uid/events';
  static String eventDoc(String uid, String eventId) =>
      'users/$uid/events/$eventId';
}
