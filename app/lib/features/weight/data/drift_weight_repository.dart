import 'package:drift/drift.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/features/weight/domain/weight_entry.dart';
import 'package:nutrivision/features/weight/domain/weight_repository.dart';

/// Drift-backed body weight repository.
final class DriftWeightRepository implements WeightRepository {
  const DriftWeightRepository(this._db);

  static const double maxWeightKg = 500.0;

  final AppDatabase _db;

  @override
  Stream<List<WeightEntry>> watchAllEntries() {
    return (_db.select(_db.weightEntriesTable)..orderBy([
          (w) => OrderingTerm.desc(w.localDay),
          (w) => OrderingTerm.desc(w.measuredAtUtc),
        ]))
        .watch()
        .map((rows) => rows.map(_mapRow).toList(growable: false));
  }

  @override
  Future<List<WeightEntry>> getEntriesForDays(List<String> localDays) async {
    if (localDays.isEmpty) {
      return const [];
    }
    final rows =
        await (_db.select(_db.weightEntriesTable)
              ..where((w) => w.localDay.isIn(localDays))
              ..orderBy([
                (w) => OrderingTerm.asc(w.localDay),
                (w) => OrderingTerm.asc(w.measuredAtUtc),
              ]))
            .get();
    return rows.map(_mapRow).toList(growable: false);
  }

  @override
  Future<void> saveEntry(WeightEntry entry) async {
    if (!entry.kg.isFinite || entry.kg <= 0 || entry.kg > maxWeightKg) {
      throw ArgumentError.value(
        entry.kg,
        'kg',
        'Weight must be finite in (0, $maxWeightKg] kg.',
      );
    }
    await _db
        .into(_db.weightEntriesTable)
        .insertOnConflictUpdate(
          WeightEntriesTableCompanion.insert(
            id: entry.id,
            measuredAtUtc: entry.measuredAtUtc.toUtc().toIso8601String(),
            localDay: entry.localDay,
            kg: entry.kg,
          ),
        );
  }

  @override
  Future<void> deleteEntry(String id) async {
    await (_db.delete(
      _db.weightEntriesTable,
    )..where((w) => w.id.equals(id))).go();
  }

  WeightEntry _mapRow(WeightEntryRow row) {
    return WeightEntry(
      id: row.id,
      measuredAtUtc: DateTime.parse(row.measuredAtUtc).toUtc(),
      localDay: row.localDay,
      kg: row.kg,
    );
  }
}
