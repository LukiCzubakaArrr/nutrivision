import 'package:nutrivision/features/hydration/domain/water_entry.dart';

/// Abstract local hydration repository (`F13`).
abstract interface class HydrationRepository {
  Stream<List<WaterEntry>> watchEntriesForDay(String localDay);
  Future<List<WaterEntry>> getEntriesForDay(String localDay);
  Future<Map<String, int>> getDailyTotalsForDays(List<String> localDays);
  Future<void> addEntry(WaterEntry entry);
  Future<void> deleteEntry(String id);
}
