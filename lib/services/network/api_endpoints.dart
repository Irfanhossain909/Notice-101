/// Centralized API endpoint definitions matching the Assessment Brief.
abstract final class ApiEndpoints {
  static const String notices = '/notices';

  static String markNoticeRead(String id) => '/notices/$id/read';

  static const String markAllNoticesRead = '/notices/read-all';
}
