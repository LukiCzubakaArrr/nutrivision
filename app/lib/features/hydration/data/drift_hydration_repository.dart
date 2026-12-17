import 'package:drift/drift.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/features/hydration/domain/hydration_repository.dart';
import 'package:nutrivision/features/hydration/domain/water_entry.dart';

/// Drift-backed hydration repository.
final class DriftHydrationRepository implements HydrationRepository {
  const DriftHydrationRepository(this._db);

  static const int maxSinglePortionMl = 10000;

  final AppDatabase _db;

  @override
  Stream<List<WaterEntry>> watchEntriesForDay(String localDay) {
    return (_db.select(_db.waterEntriesTable)
          ..where((w) => w.localDay.equals(localDay))
          ..orderBy([(w) => OrderingTerm.desc(w.consumedAtUtc)]))
        .watch()
        .map((rows) => rows.map(_mapRow).toList(growable: false));
  }

  @override
  Future<List<WaterEntry>> getEntriesForDay(String localDay) async {
    final rows =
        await (_db.select(_db.waterEntriesTable)
              ..where((w) => w.localDay.equals(localDay))
              ..orderBy([(w) => OrderingTerm.desc(w.consumedAtUtc)]))
            .get();
    return rows.map(_mapRow).toList(growable: false);
  }

  @override
  Future<Map<String, int>> getDailyTotalsForDays(List<String> localDays) async {
    if (localDays.isEmpty) {
      return const {};
    }
    final rows = await (_db.select(
      _db.waterEntriesTable,
    )..where((w) => w.localDay.isIn(localDays))).get();
    final totals = <String, int>{};
    for (final row in rows) {
      totals[row.localDay] = (totals[row.localDay] ?? 0) + row.ml;
    }
    return totals;
  }

  @override
  Future<void> addEntry(WaterEntry entry) async {
    if (entry.ml <= 0 || entry.ml > maxSinglePortionMl) {
      throw ArgumentError.value(
        entry.ml,
        'ml',
        'Water portion must be in (0, $maxSinglePortionMl] ml.',
      );
    }
    await _db
        .into(_db.waterEntriesTable)
        .insertOnConflictUpdate(
          WaterEntriesTableCompanion.insert(
            id: entry.id,
            consumedAtUtc: entry.consumedAtUtc.toUtc().toIso8601String(),
            localDay: entry.localDay,
            ml: entry.ml,
          ),
        );
  }

  @override
  Future<void> deleteEntry(String id) async {
    await (_db.delete(
      _db.waterEntriesTable,
    )..where((w) => w.id.equals(id))).go();
  }

  WaterEntry _mapRow(WaterEntryRow row) {
    return WaterEntry(
      id: row.id,
      consumedAtUtc: DateTime.parse(row.consumedAtUtc).toUtc(),
      localDay: row.localDay,
      ml: row.ml,
    );
  }
}
