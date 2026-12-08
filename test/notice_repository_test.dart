import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/repositories/notice_repository.dart';
import 'package:notice_101/services/network/api_exceptions.dart';
import 'package:notice_101/services/network/dio_service.dart';
import 'package:notice_101/services/network/mock_notice_adapter.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late DioService dioService;
  late LocalStorageService storageService;
  late NoticeRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    storageService = LocalStorageService(prefs: prefs);
    dioService = DioService(
      mockAdapter: MockNoticeAdapter(responseDelay: Duration.zero),
    );
    repository = NoticeRepository(
      dioService: dioService,
      storageService: storageService,
    );
  });

  test('getNotices returns all 12 mock notices', () async {
    final notices = await repository.getNotices();
    expect(notices.length, 12);
    expect(notices.first.id, 'n_001');
    expect(notices.first.titleBn, isNotEmpty);
  });

  test('getNotices(unreadOnly: true) returns only unread notices', () async {
    final unread = await repository.getNotices(unreadOnly: true);
    expect(unread, isNotEmpty);
    expect(unread.every((n) => !n.isRead), isTrue);
  });

  test('markNoticeAsRead marks a single notice as read', () async {
    final res = await repository.markNoticeAsRead('n_001');
    expect(res.id, 'n_001');
    expect(res.isRead, isTrue);

    final unread = await repository.getNotices(unreadOnly: true);
    expect(unread.any((n) => n.id == 'n_001'), isFalse);
  });

  test('markAllNoticesAsRead marks all unread notices as read', () async {
    final initialUnread = await repository.getNotices(unreadOnly: true);
    final updated = await repository.markAllNoticesAsRead();
    expect(updated, initialUnread.length);

    final afterUnread = await repository.getNotices(unreadOnly: true);
    expect(afterUnread, isEmpty);
  });

  test('single-use failure switches throw ApiException once and auto-reset',
      () async {
    repository.armFailNextLoad();
    await expectLater(
      repository.getNotices(),
      throwsA(isA<ApiException>()),
    );
    final recovered = await repository.getNotices();
    expect(recovered.length, 12);

    repository.armFailNextMarkRead();
    await expectLater(
      repository.markNoticeAsRead('n_001'),
      throwsA(isA<ApiException>()),
    );
    final readSuccess = await repository.markNoticeAsRead('n_001');
    expect(readSuccess.isRead, isTrue);
  });

  test('reconciles persisted read flags after restart', () async {
    await storageService.markAsRead('n_001');
    final freshDio = DioService(
      mockAdapter: MockNoticeAdapter(responseDelay: Duration.zero),
    );
    final freshRepo = NoticeRepository(
      dioService: freshDio,
      storageService: storageService,
    );
    freshRepo.syncStorageWithMockTransport();

    final notices = await freshRepo.getNotices();
    final n1 = notices.firstWhere((n) => n.id == 'n_001');
    expect(n1.isRead, isTrue);
  });
}
