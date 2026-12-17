import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:vdzu/core/constants/firestore_paths.dart';
import 'package:vdzu/core/errors/app_exception.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/features/events/domain/models/tracked_event.dart';

/// Persistence boundary for user-scoped birthdays, anniversaries, and events.
abstract interface class EventsDataSource {
  Stream<List<TrackedEvent>> watchEvents(String uid);
  Future<List<TrackedEvent>> fetchEvents(String uid);
  Future<void> saveEvent(String uid, TrackedEvent event);
  Future<void> deleteEvent(String uid, String eventId);
}

/// Firestore implementation scoped strictly to `users/{uid}/events/{eventId}`.
class FirestoreEventsDataSource implements EventsDataSource {
  FirestoreEventsDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _collection(String uid) {
    return _firestore.collection(FirestorePaths.eventsCollection(uid));
  }

  @override
  Stream<List<TrackedEvent>> watchEvents(String uid) {
    return _collection(uid).snapshots().map(
      (snap) => snap.docs
          .map((doc) => TrackedEvent.fromJson({...doc.data(), 'id': doc.id}))
          .toList(growable: false),
    );
  }

  @override
  Future<List<TrackedEvent>> fetchEvents(String uid) async {
    final snap = await _collection(uid).get();
    return snap.docs
        .map((doc) => TrackedEvent.fromJson({...doc.data(), 'id': doc.id}))
        .toList(growable: false);
  }

  @override
  Future<void> saveEvent(String uid, TrackedEvent event) async {
    final json = event.toJson()..remove('id');
    await _collection(uid).doc(event.id).set(json, SetOptions(merge: true));
  }

  @override
  Future<void> deleteEvent(String uid, String eventId) async {
    await _collection(uid).doc(eventId).delete();
  }
}

/// Repository enforcing validation, normalization, and sync-ID preservation.
class EventsRepository {
  EventsRepository(this._dataSource, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final EventsDataSource _dataSource;
  final Uuid _uuid;

  Stream<List<TrackedEvent>> watchEvents(String uid) {
    if (uid.trim().isEmpty) return const Stream.empty();
    return _dataSource.watchEvents(uid);
  }

  Future<List<TrackedEvent>> fetchEvents(String uid) {
    _requireUid(uid);
    return _dataSource.fetchEvents(uid);
  }

  Future<TrackedEvent> upsertEvent(
    String uid, {
    String? existingId,
    required String title,
    String? personName,
    required DateTime eventDate,
    required bool hasYear,
    required EventType type,
    required bool isRecurringAnnual,
    required List<int> reminderOffsets,
    String? notes,
    String? googleCalendarEventId,
    String? googleCalendarId,
    DateTime? lastSyncedAt,
    DateTime? createdAt,
  }) async {
    _requireUid(uid);
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw const ValidationException('Event title is required.');
    }

    final cleanOffsets = reminderOffsets.toSet().toList()..sort((a, b) => b.compareTo(a));
    final trimmedPerson = personName?.trim();
    final trimmedNotes = notes?.trim();

    final event = TrackedEvent(
      id: (existingId != null && existingId.trim().isNotEmpty)
          ? existingId
          : _uuid.v4(),
      title: trimmedTitle,
      personName: (trimmedPerson == null || trimmedPerson.isEmpty)
          ? null
          : trimmedPerson,
      eventDate: eventDate.dateOnly,
      hasYear: hasYear,
      type: type,
      isRecurringAnnual: isRecurringAnnual,
      reminderOffsets: cleanOffsets,
      notes: (trimmedNotes == null || trimmedNotes.isEmpty)
          ? null
          : trimmedNotes,
      googleCalendarEventId: googleCalendarEventId,
      googleCalendarId: googleCalendarId,
      lastSyncedAt: lastSyncedAt,
      createdAt: createdAt ?? DateTime.now(),
    );

    try {
      await _dataSource.saveEvent(uid, event);
      return event;
    } catch (error) {
      throw StorageException('Failed to save event.', error);
    }
  }

  Future<void> markSynced(
    String uid,
    TrackedEvent event, {
    required String googleCalendarEventId,
    required String googleCalendarId,
  }) async {
    _requireUid(uid);
    final updated = event.copyWith(
      googleCalendarEventId: googleCalendarEventId,
      googleCalendarId: googleCalendarId,
      lastSyncedAt: DateTime.now(),
    );
    await _dataSource.saveEvent(uid, updated);
  }

  Future<void> deleteEvent(String uid, String eventId) async {
    _requireUid(uid);
    try {
      await _dataSource.deleteEvent(uid, eventId);
    } catch (error) {
      throw StorageException('Failed to delete event.', error);
    }
  }

  void _requireUid(String uid) {
    if (uid.trim().isEmpty) {
      throw const AuthException('Sign in required to manage events.');
    }
  }
}
