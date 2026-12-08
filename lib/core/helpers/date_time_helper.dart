/// Helpers for formatting published timestamps and notice categories.
abstract final class DateTimeHelper {
  /// Returns a clean display string for `published_at` values.
  /// Supports `HH:mm:ss` or ISO-8601 strings safely.
  static String formatPublishedAt(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';

    final hhmmss = RegExp(r'^(\d{2}):(\d{2})(:\d{2})?$').firstMatch(trimmed);
    if (hhmmss != null) {
      final hour = int.tryParse(hhmmss.group(1) ?? '') ?? 0;
      final minute = hhmmss.group(2) ?? '00';
      final period = hour >= 12 ? 'PM' : 'AM';
      final hour12 = hour % 12 == 0 ? 12 : hour % 12;
      return '$hour12:$minute $period';
    }

    final parsed = DateTime.tryParse(trimmed);
    if (parsed != null) {
      final hour = parsed.hour;
      final minute = parsed.minute.toString().padLeft(2, '0');
      final period = hour >= 12 ? 'PM' : 'AM';
      final hour12 = hour % 12 == 0 ? 12 : hour % 12;
      return '$hour12:$minute $period';
    }

    return trimmed;
  }
}
