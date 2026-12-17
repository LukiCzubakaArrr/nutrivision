import 'package:nutrivision/features/weight/domain/weight_entry.dart';

/// Abstract local body weight repository (`F12`).
abstract interface class WeightRepository {
  Stream<List<WeightEntry>> watchAllEntries();
  Future<List<WeightEntry>> getEntriesForDays(List<String> localDays);
  Future<void> saveEntry(WeightEntry entry);
  Future<void> deleteEntry(String id);
}
