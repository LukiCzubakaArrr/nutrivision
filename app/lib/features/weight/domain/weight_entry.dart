/// Pure domain body weight measurement (`docs/DATABASE.md`, `F12`).
final class WeightEntry {
  const WeightEntry({
    required this.id,
    required this.measuredAtUtc,
    required this.localDay,
    required this.kg,
  });

  final String id;
  final DateTime measuredAtUtc;
  final String localDay;
  final double kg;
}
