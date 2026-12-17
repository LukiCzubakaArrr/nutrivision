/// Pure domain hydration record (`docs/DATABASE.md`).
final class WaterEntry {
  const WaterEntry({
    required this.id,
    required this.consumedAtUtc,
    required this.localDay,
    required this.ml,
  });

  final String id;
  final DateTime consumedAtUtc;
  final String localDay;
  final int ml;
}
