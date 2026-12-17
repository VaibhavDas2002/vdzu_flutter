import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vdzu/core/constants/firestore_paths.dart';

part 'firestore_service.g.dart';

/// Configures Firestore offline persistence cleanly at startup.
abstract final class FirestoreConfigurator {
  static void configurePersistence(FirebaseFirestore firestore) {
    firestore.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }
}

/// Verifies live Cloud Firestore read/write connectivity under `users/{uid}`.
class FirestoreHealthService {
  const FirestoreHealthService(this._firestore);

  final FirebaseFirestore _firestore;

  Future<Duration> verifyConnectionAndWrite(String uid) async {
    final stopwatch = Stopwatch()..start();
    final docRef = _firestore.doc(FirestorePaths.userDoc(uid));
    await docRef.set({
      'lastHealthCheckAt': FieldValue.serverTimestamp(),
      'healthCheckStatus': 'ok',
    }, SetOptions(merge: true));
    final snapshot = await docRef.get(const GetOptions(source: Source.server));
    stopwatch.stop();
    if (!snapshot.exists) {
      throw StateError('Firestore write succeeded but document was not found.');
    }
    return stopwatch.elapsed;
  }
}

@Riverpod(keepAlive: true)
FirebaseFirestore firebaseFirestore(Ref ref) {
  return FirebaseFirestore.instance;
}

@Riverpod(keepAlive: true)
FirestoreHealthService firestoreHealthService(Ref ref) {
  return FirestoreHealthService(ref.watch(firebaseFirestoreProvider));
}
