import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:notice_101/features/notices/controllers/notice_controller.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/features/notices/repositories/notice_repository.dart';
import 'package:notice_101/services/network/dio_service.dart';
import 'package:notice_101/services/network/mock_notice_adapter.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late NoticeController controller;
  late NoticeRepository repository;
  late LocalStorageService storageService;

  setUp(() async {
    Get.testMode = true;
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    storageService = LocalStorageService(prefs: prefs);
    final dioService = DioService(
      mockAdapter: MockNoticeAdapter(responseDelay: Duration.zero),
    );
    repository = NoticeRepository(
      dioService: dioService,
      storageService: storageService,
    );
    controller = NoticeController(
      repository: repository,
      storageService: storageService,
    );
  });

  tearDown(Get.reset);

  test('loads notices and calculates unread count', () async {
    await controller.loadNotices();
    expect(controller.notices.length, 12);
    expect(controller.unreadCount.value, 5);
  });

  test('opening unread notice expands it and marks it read optimistically',
      () async {
    await controller.loadNotices();
    final unreadNotice = controller.notices.firstWhere((n) => !n.isRead);
    final beforeCount = controller.unreadCount.value;

    controller.onTapNotice(unreadNotice);
    expect(controller.expandedNoticeId.value, unreadNotice.id);
    expect(controller.unreadCount.value, beforeCount - 1);
    expect(
      controller.notices.firstWhere((n) => n.id == unreadNotice.id).isRead,
      isTrue,
    );
  });

  test('markNoticeAsRead rolls back on failure while keeping card expanded',
      () async {
    await controller.loadNotices();
    final unreadNotice = controller.notices.firstWhere((n) => !n.isRead);
    final beforeCount = controller.unreadCount.value;

    repository.armFailNextMarkRead();
    controller.expandedNoticeId.value = unreadNotice.id;
    await controller.markNoticeAsRead(unreadNotice.id);

    expect(controller.expandedNoticeId.value, unreadNotice.id);
    expect(controller.unreadCount.value, beforeCount);
    expect(
      controller.notices.firstWhere((n) => n.id == unreadNotice.id).isRead,
      isFalse,
    );
  });

  test('markAllAsRead updates all to read and rolls back on failure', () async {
    await controller.loadNotices();
    expect(controller.unreadCount.value, greaterThan(0));

    repository.armFailNextMarkAllRead();
    await controller.markAllAsRead();
    expect(controller.unreadCount.value, 5);

    await controller.markAllAsRead();
    expect(controller.unreadCount.value, 0);
  });

  test('selectFilter(unread) filters to unread notices only', () async {
    await controller.loadNotices();
    await controller.selectFilter(NoticeFilterType.unread);
    expect(controller.visibleNotices.every((n) => !n.isRead), isTrue);
  });
}
