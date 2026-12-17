import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:vdzu/core/constants/app_constants.dart';
import 'package:vdzu/core/constants/firestore_paths.dart';
import 'package:vdzu/core/errors/app_exception.dart';
import 'package:vdzu/core/extensions/date_time_extensions.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';

/// Persistence boundary for multi-person cycle profiles and cycle logs.
abstract interface class CycleDataSource {
  Stream<List<CycleProfile>> watchProfiles(String uid);
  Future<void> saveProfile(String uid, CycleProfile profile);
  Future<void> deleteProfile(String uid, String profileId);

  Stream<List<CycleLog>> watchLogs(String uid, String profileId);
  Future<void> saveLog(String uid, String profileId, CycleLog log);
  Future<void> deleteLog(String uid, String profileId, String logId);
}

/// Firestore implementation under `users/{uid}/cycle_profiles/{profileId}/logs/{logId}`.
class FirestoreCycleDataSource implements CycleDataSource {
  FirestoreCycleDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _profilesCol(String uid) {
    return _firestore.collection(FirestorePaths.cycleProfilesCollection(uid));
  }

  CollectionReference<Map<String, dynamic>> _logsCol(
    String uid,
    String profileId,
  ) {
    return _firestore.collection(
      FirestorePaths.cycleLogsCollection(uid, profileId),
    );
  }

  @override
  Stream<List<CycleProfile>> watchProfiles(String uid) {
    return _profilesCol(uid)
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map(
                (doc) => CycleProfile.fromJson({...doc.data(), 'id': doc.id}),
              )
              .toList(growable: false),
        );
  }

  @override
  Future<void> saveProfile(String uid, CycleProfile profile) async {
    final json = profile.toJson()..remove('id');
    await _profilesCol(uid).doc(profile.id).set(json, SetOptions(merge: true));
  }

  @override
  Future<void> deleteProfile(String uid, String profileId) async {
    final logsSnap = await _logsCol(uid, profileId).get();
    final batch = _firestore.batch();
    for (final doc in logsSnap.docs) {
      batch.delete(doc.reference);
    }
    batch.delete(_profilesCol(uid).doc(profileId));
    await batch.commit();
  }

  @override
  Stream<List<CycleLog>> watchLogs(String uid, String profileId) {
    return _logsCol(uid, profileId)
        .orderBy('startDate', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => CycleLog.fromJson({...doc.data(), 'id': doc.id}))
              .toList(growable: false),
        );
  }

  @override
  Future<void> saveLog(String uid, String profileId, CycleLog log) async {
    final json = log.toJson()..remove('id');
    await _logsCol(uid, profileId)
        .doc(log.id)
        .set(json, SetOptions(merge: true));
  }

  @override
  Future<void> deleteLog(String uid, String profileId, String logId) async {
    await _logsCol(uid, profileId).doc(logId).delete();
  }
}

/// Repository enforcing validation, date normalization, and typed errors.
class CycleRepository {
  CycleRepository(this._dataSource, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final CycleDataSource _dataSource;
  final Uuid _uuid;

  Stream<List<CycleProfile>> watchProfiles(String uid) {
    if (uid.trim().isEmpty) return const Stream.empty();
    return _dataSource.watchProfiles(uid);
  }

  Stream<List<CycleLog>> watchLogs(String uid, String profileId) {
    if (uid.trim().isEmpty || profileId.trim().isEmpty) {
      return const Stream.empty();
    }
    return _dataSource.watchLogs(uid, profileId);
  }

  Future<CycleProfile> upsertProfile(
    String uid, {
    String? existingId,
    required String name,
    required String relationshipLabel,
    required String avatarKey,
    required int colorValue,
    required int averageCycleLength,
    required int averagePeriodLength,
    bool remindersEnabled = true,
    int reminderDaysBefore = AppConstants.defaultCycleReminderDaysBefore,
    DateTime? createdAt,
  }) async {
    _requireUid(uid);
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw const ValidationException('Profile name is required.');
    }
    if (averageCycleLength < AppConstants.minCycleLengthDays ||
        averageCycleLength > AppConstants.maxCycleLengthDays) {
      throw const ValidationException(
        'Cycle length must be between 15 and 60 days.',
      );
    }
    if (averagePeriodLength < AppConstants.minPeriodLengthDays ||
        averagePeriodLength > AppConstants.maxPeriodLengthDays) {
      throw const ValidationException(
        'Period length must be between 1 and 14 days.',
      );
    }

    final profile = CycleProfile(
      id: (existingId != null && existingId.trim().isNotEmpty)
          ? existingId
          : _uuid.v4(),
      name: trimmedName,
      relationshipLabel: relationshipLabel.trim().isEmpty
          ? 'Self'
          : relationshipLabel.trim(),
      avatarKey: avatarKey.trim().isEmpty ? 'person' : avatarKey.trim(),
      colorValue: colorValue,
      averageCycleLength: averageCycleLength,
      averagePeriodLength: averagePeriodLength,
      remindersEnabled: remindersEnabled,
      reminderDaysBefore: reminderDaysBefore.clamp(0, 14),
      createdAt: createdAt ?? DateTime.now(),
    );

    try {
      await _dataSource.saveProfile(uid, profile);
      return profile;
    } catch (error) {
      throw StorageException('Failed to save cycle profile.', error);
    }
  }

  Future<void> deleteProfile(String uid, String profileId) async {
    _requireUid(uid);
    try {
      await _dataSource.deleteProfile(uid, profileId);
    } catch (error) {
      throw StorageException('Failed to delete cycle profile.', error);
    }
  }

  Future<CycleLog> upsertLog(
    String uid,
    String profileId, {
    String? existingId,
    required DateTime startDate,
    DateTime? endDate,
    required FlowIntensity flowIntensity,
    required List<String> symptoms,
    required String mood,
    String? notes,
    DateTime? createdAt,
  }) async {
    _requireUid(uid);
    final normalizedStart = startDate.dateOnly;
    final normalizedEnd = endDate?.dateOnly;

    if (normalizedEnd != null && normalizedEnd.isBefore(normalizedStart)) {
      throw const ValidationException(
        'End date cannot be earlier than start date.',
      );
    }

    final trimmedNotes = notes?.trim();
    final log = CycleLog(
      id: (existingId != null && existingId.trim().isNotEmpty)
          ? existingId
          : _uuid.v4(),
      startDate: normalizedStart,
      endDate: normalizedEnd,
      flowIntensity: flowIntensity,
      symptoms: symptoms.where((s) => s.trim().isNotEmpty).toList(),
      mood: mood.trim().isEmpty ? 'Calm' : mood.trim(),
      notes: (trimmedNotes == null || trimmedNotes.isEmpty) ? null : trimmedNotes,
      createdAt: createdAt ?? DateTime.now(),
    );

    try {
      await _dataSource.saveLog(uid, profileId, log);
      return log;
    } catch (error) {
      throw StorageException('Failed to save cycle log.', error);
    }
  }

  Future<void> deleteLog(String uid, String profileId, String logId) async {
    _requireUid(uid);
    try {
      await _dataSource.deleteLog(uid, profileId, logId);
    } catch (error) {
      throw StorageException('Failed to delete cycle log.', error);
    }
  }

  void _requireUid(String uid) {
    if (uid.trim().isEmpty) {
      throw const AuthException('Sign in required to access cycle records.');
    }
  }
}
