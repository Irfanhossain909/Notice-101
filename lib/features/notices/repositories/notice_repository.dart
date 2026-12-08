import 'package:notice_101/core/utils/app_logger.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/services/network/api_endpoints.dart';
import 'package:notice_101/services/network/api_exceptions.dart';
import 'package:notice_101/services/network/dio_service.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';

/// Singleton repository serving as the single source of truth for Notices.
/// Coordinates [DioService] and [LocalStorageService].
class NoticeRepository {
  NoticeRepository({
    required DioService dioService,
    required LocalStorageService storageService,
  })  : _dioService = dioService,
        _storageService = storageService;

  final DioService _dioService;
  final LocalStorageService _storageService;

  /// Syncs persisted read flags into the mock transport on startup.
  void syncStorageWithMockTransport() {
    _dioService.mockAdapter.syncReadStates(
      readIds: _storageService.getReadIds(),
      unreadOverrideIds: _storageService.getUnreadOverrideIds(),
    );
  }

  /// Fetches all notices (`GET /notices`) or unread notices (`GET /notices?filter=unread`)
  /// and reconciles them with local persistence.
  Future<List<NoticeModel>> getNotices({bool unreadOnly = false}) async {
    try {
      AppLogger.info(
        'Fetching notices (unreadOnly: $unreadOnly)',
        tag: 'NoticeRepository',
      );
      final response = await _dioService.get<Map<String, dynamic>>(
        ApiEndpoints.notices,
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );

      final data = response.data;
      if (data == null) {
        throw const ApiException(
          type: ApiExceptionType.badResponse,
          userMessage: 'Unexpected server response. Please try again.',
          debugMessage: 'Response body was null for GET /notices',
        );
      }

      final parsed = NoticeListResponse.fromJson(data);
      final readIds = _storageService.getReadIds();
      final unreadOverrideIds = _storageService.getUnreadOverrideIds();

      final reconciled = parsed.notices.map((notice) {
        if (unreadOverrideIds.contains(notice.id)) {
          return notice.copyWith(isRead: false);
        }
        if (readIds.contains(notice.id)) {
          return notice.copyWith(isRead: true);
        }
        return notice;
      }).toList();

      if (unreadOnly) {
        return reconciled.where((n) => !n.isRead).toList();
      }
      return reconciled;
    } on ApiException {
      rethrow;
    } catch (e, st) {
      AppLogger.error(
        'Failed to parse notices',
        tag: 'NoticeRepository',
        error: e,
        stackTrace: st,
      );
      throw ApiException(
        type: ApiExceptionType.badResponse,
        userMessage: 'Unexpected server response. Please try again.',
        debugMessage: e.toString(),
      );
    }
  }

  /// Sends `POST /notices/{id}/read`.
  Future<NoticeReadResponse> markNoticeAsRead(String noticeId) async {
    try {
      AppLogger.info('POST read for $noticeId', tag: 'NoticeRepository');
      final response = await _dioService.post<Map<String, dynamic>>(
        ApiEndpoints.markNoticeRead(noticeId),
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException(
          type: ApiExceptionType.badResponse,
          userMessage: "Couldn't mark as read",
          debugMessage: 'Null response for POST /notices/{id}/read',
        );
      }
      return NoticeReadResponse.fromJson(data);
    } on ApiException {
      rethrow;
    } catch (e, st) {
      AppLogger.error(
        'Failed markNoticeAsRead($noticeId)',
        tag: 'NoticeRepository',
        error: e,
        stackTrace: st,
      );
      throw ApiException(
        type: ApiExceptionType.unknown,
        userMessage: "Couldn't mark as read",
        debugMessage: e.toString(),
      );
    }
  }

  /// Sends `POST /notices/read-all`.
  Future<int> markAllNoticesAsRead() async {
    try {
      AppLogger.info('POST read-all', tag: 'NoticeRepository');
      final response = await _dioService.post<Map<String, dynamic>>(
        ApiEndpoints.markAllNoticesRead,
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException(
          type: ApiExceptionType.badResponse,
          userMessage: "Couldn't mark all as read",
          debugMessage: 'Null response for POST /notices/read-all',
        );
      }
      final updated = data['updated'];
      return updated is int ? updated : int.tryParse('$updated') ?? 0;
    } on ApiException {
      rethrow;
    } catch (e, st) {
      AppLogger.error(
        'Failed markAllNoticesAsRead()',
        tag: 'NoticeRepository',
        error: e,
        stackTrace: st,
      );
      throw ApiException(
        type: ApiExceptionType.unknown,
        userMessage: "Couldn't mark all as read",
        debugMessage: e.toString(),
      );
    }
  }

  // Debug helpers forwarding to centralized DioService.mockAdapter
  void armFiveSecondDelayOnce() =>
      _dioService.mockAdapter.useFiveSecondDelayOnce = true;
  void armFailNextLoad() => _dioService.mockAdapter.failNextLoad = true;
  void armFailNextMarkRead() =>
      _dioService.mockAdapter.failNextMarkRead = true;
  void armFailNextMarkAllRead() =>
      _dioService.mockAdapter.failNextMarkAllRead = true;
  void armEmptyOnce() => _dioService.mockAdapter.returnEmptyOnce = true;
}
