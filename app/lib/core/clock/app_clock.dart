/// Clock abstraction injected into providers and domain logic for deterministic tests.
abstract interface class AppClock {
  DateTime now();
}

/// Default wall-clock implementation.
final class SystemAppClock implements AppClock {
  const SystemAppClock();

  @override
  DateTime now() => DateTime.now();
}
