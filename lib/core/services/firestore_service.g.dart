// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firestore_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firebaseFirestore)
final firebaseFirestoreProvider = FirebaseFirestoreProvider._();

final class FirebaseFirestoreProvider
    extends
        $FunctionalProvider<
          FirebaseFirestore,
          FirebaseFirestore,
          FirebaseFirestore
        >
    with $Provider<FirebaseFirestore> {
  FirebaseFirestoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseFirestoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseFirestoreHash();

  @$internal
  @override
  $ProviderElement<FirebaseFirestore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FirebaseFirestore create(Ref ref) {
    return firebaseFirestore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseFirestore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseFirestore>(value),
    );
  }
}

String _$firebaseFirestoreHash() => r'da44e0544482927855093596d84cb41842b27214';

@ProviderFor(firestoreHealthService)
final firestoreHealthServiceProvider = FirestoreHealthServiceProvider._();

final class FirestoreHealthServiceProvider
    extends
        $FunctionalProvider<
          FirestoreHealthService,
          FirestoreHealthService,
          FirestoreHealthService
        >
    with $Provider<FirestoreHealthService> {
  FirestoreHealthServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firestoreHealthServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firestoreHealthServiceHash();

  @$internal
  @override
  $ProviderElement<FirestoreHealthService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FirestoreHealthService create(Ref ref) {
    return firestoreHealthService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirestoreHealthService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirestoreHealthService>(value),
    );
  }
}

String _$firestoreHealthServiceHash() =>
    r'0535f6f774c9d26a0796fa6603780662e255e5de';
