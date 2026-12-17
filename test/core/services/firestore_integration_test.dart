import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vdzu/core/constants/firestore_paths.dart';
import 'package:vdzu/core/services/firestore_service.dart';
import 'package:vdzu/features/cycle_tracker/data/cycle_repository.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/events/data/events_repository.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';
import 'package:vdzu/features/wishlist/data/wishlist_repository.dart';
import 'package:vdzu/features/wishlist/domain/models/wishlist_item.dart';

void main() {
  group('Cloud Firestore DataSources Integration (FakeFirebaseFirestore)', () {
    late FakeFirebaseFirestore firestore;
    const uid = 'test-user-uid';

    setUp(() {
      firestore = FakeFirebaseFirestore();
    });

    test('FirestoreHealthService writes and reads back user health check doc', () async {
      final service = FirestoreHealthService(firestore);
      final elapsed = await service.verifyConnectionAndWrite(uid);

      expect(elapsed, isNotNull);
      final doc = await firestore.doc(FirestorePaths.userDoc(uid)).get();
      expect(doc.exists, isTrue);
      expect(doc.data()?['healthCheckStatus'], 'ok');
      expect(doc.data()?['lastHealthCheckAt'], isNotNull);
    });

    test('FirestoreWishlistDataSource inserts, streams, updates, and deletes under users/{uid}/wishlist', () async {
      final dataSource = FirestoreWishlistDataSource(firestore);
      final repo = WishlistRepository(dataSource);

      final created = await repo.upsertItem(
        uid,
        title: 'Sony WH-1000XM5',
        storeName: 'Amazon',
        productUrl: 'https://amazon.in/dp/example',
        price: 29990,
        currency: 'INR',
        priority: WishlistPriority.high,
        category: 'Electronics',
        notes: 'Matte black',
      );

      final rawSnap = await firestore
          .collection(FirestorePaths.wishlistCollection(uid))
          .doc(created.id)
          .get();
      expect(rawSnap.exists, isTrue);
      expect(rawSnap.data()?['title'], 'Sony WH-1000XM5');
      expect(rawSnap.data()?['price'], 29990);

      final firstEmission = await repo.watchItems(uid).first;
      expect(firstEmission.length, 1);
      expect(firstEmission.first.id, created.id);

      await repo.togglePurchased(uid, created.id, isPurchased: true);
      final afterToggle = await repo.watchItems(uid).first;
      expect(afterToggle.first.isPurchased, isTrue);

      await repo.deleteItem(uid, created.id);
      final afterDelete = await repo.watchItems(uid).first;
      expect(afterDelete, isEmpty);
    });

    test('FirestoreCycleDataSource inserts profiles + subcollection logs and batch deletes profile', () async {
      final dataSource = FirestoreCycleDataSource(firestore);
      final repo = CycleRepository(dataSource);

      final profile = await repo.upsertProfile(
        uid,
        name: 'Partner',
        relationshipLabel: 'Partner',
        avatarKey: 'favorite',
        colorValue: 0xFFE11D48,
        averageCycleLength: 29,
        averagePeriodLength: 5,
      );

      final log = await repo.upsertLog(
        uid,
        profile.id,
        startDate: DateTime(2026, 12, 1),
        endDate: DateTime(2026, 12, 5),
        flowIntensity: FlowIntensity.medium,
        symptoms: const ['Cramps', 'Fatigue'],
        mood: 'Calm',
      );

      final profiles = await repo.watchProfiles(uid).first;
      expect(profiles.length, 1);
      expect(profiles.first.name, 'Partner');

      final logs = await repo.watchLogs(uid, profile.id).first;
      expect(logs.length, 1);
      expect(logs.first.id, log.id);
      expect(logs.first.symptoms, ['Cramps', 'Fatigue']);

      await repo.deleteProfile(uid, profile.id);
      expect(await repo.watchProfiles(uid).first, isEmpty);
      final orphanLogs = await firestore
          .collection(FirestorePaths.cycleLogsCollection(uid, profile.id))
          .get();
      expect(orphanLogs.docs, isEmpty);
    });

    test('FirestoreEventsDataSource inserts, marks synced, and fetches under users/{uid}/events', () async {
      final dataSource = FirestoreEventsDataSource(firestore);
      final repo = EventsRepository(dataSource);

      final event = await repo.upsertEvent(
        uid,
        title: "Mom's Birthday",
        personName: 'Mom',
        eventDate: DateTime(1972, 11, 14),
        hasYear: true,
        type: EventType.birthday,
        isRecurringAnnual: true,
        reminderOffsets: const [7, 1, 0],
      );

      await repo.markSynced(
        uid,
        event,
        googleCalendarEventId: 'gcal-evt-123',
        googleCalendarId: 'primary',
      );

      final fetched = await repo.fetchEvents(uid);
      expect(fetched.length, 1);
      expect(fetched.first.googleCalendarEventId, 'gcal-evt-123');
      expect(fetched.first.googleCalendarId, 'primary');
      expect(fetched.first.lastSyncedAt, isNotNull);
    });
  });
}
