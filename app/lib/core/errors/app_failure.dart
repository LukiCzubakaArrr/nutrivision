/// Typed domain failures mapped cleanly without leaking raw provider errors.
enum AppFailureType {
  offline,
  quota,
  timeout,
  invalidInput,
  noFood,
  invalidResponse,
  unavailable,
  blocked,
  unknown,
}

/// Lightweight typed failure representation.
final class AppFailure {
  const AppFailure({required this.type, this.code});

  final AppFailureType type;
  final String? code;
}
