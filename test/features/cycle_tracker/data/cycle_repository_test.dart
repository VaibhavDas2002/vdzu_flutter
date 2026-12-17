import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vdzu/core/errors/app_exception.dart';
import 'package:vdzu/features/cycle_tracker/data/cycle_repository.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_log.dart';
import 'package:vdzu/features/cycle_tracker/domain/models/cycle_profile.dart';

class _MockCycleDataSource extends Mock implements CycleDataSource {}

void main() {
  late _MockCycleDataSource dataSource;
  late CycleRepository repository;

  setUpAll(() {
    registerFallbackValue(
      CycleProfile(
        id: 'fallback-profile',
        name: 'Fallback',
        createdAt: DateTime(2026, 1, 1),
      ),
    );
    registerFallbackValue(
      CycleLog(
        id: 'fallback-log',
        startDate: DateTime(2026, 1, 1),
        createdAt: DateTime(2026, 1, 1),
      ),
    );
  });

  setUp(() {
    dataSource = _MockCycleDataSource();
    repository = CycleRepository(dataSource);
  });

  group('CycleRepository', () {
    test('validates profile name and physiological lengths', () async {
      await expectLater(
        repository.upsertProfile(
          'uid-1',
          name: ' ',
          relationshipLabel: 'Self',
          avatarKey: 'person',
          colorValue: 0xFFE11D48,
          averageCycleLength: 28,
          averagePeriodLength: 5,
        ),
        throwsA(isA<ValidationException>()),
      );

      await expectLater(
        repository.upsertProfile(
          'uid-1',
          name: 'Partner',
          relationshipLabel: 'Partner',
          avatarKey: 'favorite',
          colorValue: 0xFFE11D48,
          averageCycleLength: 90,
          averagePeriodLength: 5,
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('validates log endDate is not before startDate and normalizes dates', () async {
      when(() => dataSource.saveLog(any(), any(), any())).thenAnswer((_) async {});

      await expectLater(
        repository.upsertLog(
          'uid-1',
          'prof-1',
          startDate: DateTime(2026, 5, 10, 15, 30),
          endDate: DateTime(2026, 5, 8, 9, 0),
          flowIntensity: FlowIntensity.medium,
          symptoms: const [],
          mood: 'Calm',
        ),
        throwsA(isA<ValidationException>()),
      );

      final log = await repository.upsertLog(
        'uid-1',
        'prof-1',
        startDate: DateTime(2026, 5, 10, 15, 30),
        endDate: DateTime(2026, 5, 14, 21, 0),
        flowIntensity: FlowIntensity.heavy,
        symptoms: const ['Cramps', ''],
        mood: 'Tired',
      );

      expect(log.startDate, DateTime(2026, 5, 10));
      expect(log.endDate, DateTime(2026, 5, 14));
      expect(log.symptoms, ['Cramps']);
      verify(() => dataSource.saveLog('uid-1', 'prof-1', any())).called(1);
    });
  });
}
