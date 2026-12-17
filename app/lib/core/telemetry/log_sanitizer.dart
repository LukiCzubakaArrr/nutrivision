/// Redacts potentially sensitive local paths, credentials, user identifiers,
/// and payloads from diagnostic strings before any optional error reporting.
abstract final class LogSanitizer {
  static final RegExp _googleApiKeyPattern = RegExp(r'AIza[0-9A-Za-z\-_]{16,}');
  static final RegExp _bearerPattern = RegExp(
    r'(Bearer\s+)[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );
  static final RegExp _emailPattern = RegExp(
    r'[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}',
  );
  static final RegExp _windowsPathPattern = RegExp(
    r'[A-Za-z]:\\(?:[^\s\\/:*?"<>|]+\\)*[^\s\\/:*?"<>|]*',
  );
  static final RegExp _unixPathPattern = RegExp(
    r'/(?:data|storage|sdcard|var|tmp|Users|home|private)/[^\s,;)}\]]+',
  );
  static final RegExp _fileUriPattern = RegExp(r'file://[^\s,;)}\]]+');
  static final RegExp _jsonObjectPattern = RegExp(r'\{[^{}]{0,2000}\}');
  static final RegExp _base64Pattern = RegExp(
    r'data:image/[a-zA-Z0-9+.\-]+;base64,[A-Za-z0-9+/=]+',
  );

  /// Maximum sanitized diagnostic length forwarded to optional telemetry.
  static const int maxLength = 240;

  /// Strips secrets, paths, emails, base64 image URIs, and JSON payloads from [raw].
  static String sanitizeMessage(String raw) {
    var result = raw
        .replaceAll(_base64Pattern, '<redacted-image>')
        .replaceAll(_googleApiKeyPattern, '<redacted-key>')
        .replaceAll(_bearerPattern, r'$1<redacted-token>')
        .replaceAll(_emailPattern, '<redacted-email>')
        .replaceAll(_fileUriPattern, '<redacted-path>')
        .replaceAll(_windowsPathPattern, '<redacted-path>')
        .replaceAll(_unixPathPattern, '<redacted-path>')
        .replaceAll(_jsonObjectPattern, '<redacted-json>')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    if (result.length > maxLength) {
      result = '${result.substring(0, maxLength - 3)}...';
    }
    return result;
  }

  /// Returns a redacted summary suitable for non-sensitive crash reporting.
  static String summarizeError(Object error) {
    final typeName = error.runtimeType.toString();
    final sanitizedDetail = sanitizeMessage(error.toString());
    if (sanitizedDetail.isEmpty || sanitizedDetail == typeName) {
      return typeName;
    }
    return '$typeName: $sanitizedDetail';
  }
}
