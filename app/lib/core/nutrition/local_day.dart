/// Local calendar day helpers (`YYYY-MM-DD`) safe across Daylight Saving Time transitions.
abstract final class LocalDay {
  static final RegExp _pattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  /// Formats [dateTime] in local time as `YYYY-MM-DD`.
  static String fromDateTime(DateTime dateTime) {
    final local = dateTime.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Parses a canonical `YYYY-MM-DD` string into a local midnight [DateTime].
  static DateTime parse(String localDay) {
    if (!_pattern.hasMatch(localDay)) {
      throw FormatException('Invalid local_day format: $localDay');
    }
    final parts = localDay.split('-');
    final year = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final day = int.parse(parts[2]);
    final parsed = DateTime(year, month, day);
    if (parsed.year != year || parsed.month != month || parsed.day != day) {
      throw FormatException('Invalid calendar date: $localDay');
    }
    return parsed;
  }

  /// Generates [days] local calendar dates ending at [endDate] inclusive, oldest first.
  /// Uses calendar-component subtraction so DST 23h/25h days never skip or duplicate.
  static List<String> windowEndingAt(DateTime endDate, int days) {
    if (days <= 0) {
      throw ArgumentError.value(days, 'days', 'Must be positive');
    }
    final localEnd = endDate.toLocal();
    final base = DateTime(localEnd.year, localEnd.month, localEnd.day);
    return List<String>.generate(days, (index) {
      final offset = days - 1 - index;
      final date = DateTime(base.year, base.month, base.day - offset);
      return fromDateTime(date);
    }, growable: false);
  }
}
