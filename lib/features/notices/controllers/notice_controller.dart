import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_strings.dart';
import 'package:notice_101/core/utils/app_logger.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/features/notices/repositories/notice_repository.dart';
import 'package:notice_101/services/network/api_exceptions.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';
import 'package:notice_101/shared/widgets/app_snackbar.dart';

/// Reactive GetX controller for the single-screen Student Notice Board.
class NoticeController extends GetxController {
  NoticeController({
    required NoticeRepository repository,
    required LocalStorageService storageService,
  })  : _repository = repository,
        _storageService = storageService;

  final NoticeRepository _repository;
  final LocalStorageService _storageService;

  // Reactive UI State
  final RxList<NoticeModel> notices = <NoticeModel>[].obs;
  final RxInt unreadCount = 0.obs;
  final Rx<NoticeFilterType> selectedFilter = NoticeFilterType.all.obs;
  final RxString selectedCategory = 'all'.obs;
  final RxnString expandedNoticeId = RxnString();

  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  final RxnString errorMessage = RxnString();

  final RxSet<String> pendingReadIds = <String>{}.obs;
  final RxBool isMarkingAll = false.obs;

  final RxBool isDarkMode = false.obs;
  final RxString languageCode = 'en'.obs;

  // Concurrency & Race-Condition Protection
  int _loadGeneration = 0;
  int _mutationCounter = 0;
  final Map<String, int> _noticeMutationEpoch = <String, int>{};

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _storageService.getThemeMode() == 'dark';
    languageCode.value = _storageService.getLocaleCode();
    _repository.syncStorageWithMockTransport();
    loadNotices();
  }

  /// Filtered list respecting both [selectedFilter] and bonus [selectedCategory].
  List<NoticeModel> get visibleNotices {
    return notices.where((notice) {
      if (selectedFilter.value == NoticeFilterType.unread && notice.isRead) {
        return false;
      }
      if (selectedCategory.value != 'all' &&
          notice.category.toLowerCase() != selectedCategory.value) {
        return false;
      }
      return true;
    }).toList();
  }

  void _recalculateUnreadCount() {
    unreadCount.value = notices.where((n) => !n.isRead).length;
  }

  /// Fetches notices via `GET /notices` (or `GET /notices?filter=unread` when Unread is active).
  Future<void> loadNotices({bool showSkeleton = true}) async {
    final generation = ++_loadGeneration;
    if (showSkeleton) {
      isLoading.value = true;
    }
    errorMessage.value = null;

    try {
      final fetchedAll = await _repository.getNotices(unreadOnly: false);
      if (generation != _loadGeneration) return;

      notices.assignAll(fetchedAll);
      _recalculateUnreadCount();

      // Also exercise the documented unread endpoint when Unread filter is active
      if (selectedFilter.value == NoticeFilterType.unread) {
        await _repository.getNotices(unreadOnly: true);
        if (generation != _loadGeneration) return;
      }
    } on ApiException catch (e) {
      if (generation != _loadGeneration) return;
      AppLogger.error('loadNotices failed', tag: 'NoticeController', error: e);
      if (notices.isEmpty) {
        errorMessage.value = e.userMessage;
      } else {
        AppSnackbar.show(
          message: e.userMessage,
          type: AppSnackbarType.error,
          actionLabel: AppStrings.retry.tr,
          onAction: () => loadNotices(showSkeleton: true),
        );
      }
    } finally {
      if (generation == _loadGeneration) {
        isLoading.value = false;
      }
    }
  }

  /// Pull-to-refresh: keeps existing content visible and shows snackbar on error.
  Future<void> refreshNotices() async {
    if (isRefreshing.value) return;
    final generation = ++_loadGeneration;
    isRefreshing.value = true;
    errorMessage.value = null;

    try {
      final fetched = await _repository.getNotices(unreadOnly: false);
      if (generation != _loadGeneration) return;
      notices.assignAll(fetched);
      _recalculateUnreadCount();
    } on ApiException catch (e) {
      if (generation != _loadGeneration) return;
      AppLogger.error('refreshNotices failed', tag: 'NoticeController', error: e);
      AppSnackbar.show(
        message: AppStrings.refreshFailed.tr,
        type: AppSnackbarType.error,
        actionLabel: AppStrings.retry.tr,
        onAction: refreshNotices,
      );
    } finally {
      if (generation == _loadGeneration) {
        isRefreshing.value = false;
      }
    }
  }

  /// Switches between All and Unread filters and exercises `GET /notices?filter=unread`.
  Future<void> selectFilter(NoticeFilterType filter) async {
    if (selectedFilter.value == filter) return;
    selectedFilter.value = filter;
    if (filter == NoticeFilterType.unread && notices.isNotEmpty) {
      try {
        await _repository.getNotices(unreadOnly: true);
      } on ApiException catch (e) {
        AppLogger.warning(
          'Unread filter sync warning: ${e.debugMessage}',
          tag: 'NoticeController',
        );
      }
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  /// Expands/collapses a notice card in place.
  /// If the notice is unread, immediately marks it as read optimistically.
  void onTapNotice(NoticeModel notice) {
    final isCurrentlyExpanded = expandedNoticeId.value == notice.id;
    expandedNoticeId.value = isCurrentlyExpanded ? null : notice.id;

    if (!notice.isRead) {
      markNoticeAsRead(notice.id);
    }
  }

  /// Optimistically marks a single notice as read with rollback and double-tap protection.
  Future<void> markNoticeAsRead(String noticeId) async {
    if (pendingReadIds.contains(noticeId)) {
      AppLogger.info('Duplicate read blocked for $noticeId', tag: 'NoticeController');
      return;
    }

    final index = notices.indexWhere((n) => n.id == noticeId);
    if (index == -1 || notices[index].isRead) return;

    final previousNotice = notices[index];
    final prevReadIds = _storageService.getReadIds();
    final prevUnreadOverrideIds = _storageService.getUnreadOverrideIds();
    final epoch = ++_mutationCounter;
    _noticeMutationEpoch[noticeId] = epoch;

    // 1. Optimistic UI + local persistence update
    pendingReadIds.add(noticeId);
    notices[index] = previousNotice.copyWith(isRead: true);
    _recalculateUnreadCount();
    await _storageService.markAsRead(noticeId);

    try {
      await _repository.markNoticeAsRead(noticeId);
      AppLogger.success('Marked $noticeId as read', tag: 'NoticeController');
    } on ApiException catch (e) {
      AppLogger.error('markNoticeAsRead rollback for $noticeId',
          tag: 'NoticeController', error: e);

      // Guard against stale rollback overwriting newer successful mutations
      if (_noticeMutationEpoch[noticeId] == epoch) {
        final currentIndex = notices.indexWhere((n) => n.id == noticeId);
        if (currentIndex != -1) {
          notices[currentIndex] = notices[currentIndex].copyWith(isRead: false);
          _recalculateUnreadCount();
        }
        await _storageService.restoreSnapshot(
          readIds: prevReadIds,
          unreadOverrideIds: prevUnreadOverrideIds,
        );
      }

      AppSnackbar.show(
        message: AppStrings.markReadFailed.tr,
        type: AppSnackbarType.error,
        actionLabel: AppStrings.retry.tr,
        onAction: () => markNoticeAsRead(noticeId),
      );
    } finally {
      pendingReadIds.remove(noticeId);
    }
  }

  /// Optimistically marks all unread notices as read with rollback and duplicate protection.
  Future<void> markAllAsRead() async {
    if (isMarkingAll.value) return;

    final unreadIndices = <int>[];
    final unreadIds = <String>[];
    for (var i = 0; i < notices.length; i++) {
      if (!notices[i].isRead) {
        unreadIndices.add(i);
        unreadIds.add(notices[i].id);
      }
    }
    if (unreadIds.isEmpty) return;

    final prevReadIds = _storageService.getReadIds();
    final prevUnreadOverrideIds = _storageService.getUnreadOverrideIds();
    final batchEpoch = ++_mutationCounter;
    for (final id in unreadIds) {
      _noticeMutationEpoch[id] = batchEpoch;
    }

    isMarkingAll.value = true;
    for (final idx in unreadIndices) {
      notices[idx] = notices[idx].copyWith(isRead: true);
    }
    _recalculateUnreadCount();
    await _storageService.markAllAsRead(unreadIds);

    try {
      await _repository.markAllNoticesAsRead();
      AppSnackbar.show(
        message: AppStrings.markedAllReadSuccess.tr,
        type: AppSnackbarType.success,
        duration: const Duration(seconds: 2),
      );
    } on ApiException catch (e) {
      AppLogger.error('markAllAsRead rollback', tag: 'NoticeController', error: e);

      for (final id in unreadIds) {
        if (_noticeMutationEpoch[id] == batchEpoch) {
          final idx = notices.indexWhere((n) => n.id == id);
          if (idx != -1) {
            notices[idx] = notices[idx].copyWith(isRead: false);
          }
        }
      }
      _recalculateUnreadCount();
      await _storageService.restoreSnapshot(
        readIds: prevReadIds,
        unreadOverrideIds: prevUnreadOverrideIds,
      );

      AppSnackbar.show(
        message: AppStrings.markAllReadFailed.tr,
        type: AppSnackbarType.error,
        actionLabel: AppStrings.retry.tr,
        onAction: markAllAsRead,
      );
    } finally {
      isMarkingAll.value = false;
    }
  }

  /// Bonus feature: Swipe to toggle read/unread with Undo snackbar.
  Future<void> toggleReadBySwipe(NoticeModel notice) async {
    final index = notices.indexWhere((n) => n.id == notice.id);
    if (index == -1) return;

    final wasRead = notice.isRead;
    final epoch = ++_mutationCounter;
    _noticeMutationEpoch[notice.id] = epoch;

    if (wasRead) {
      notices[index] = notice.copyWith(isRead: false);
      _recalculateUnreadCount();
      await _storageService.markAsUnread(notice.id);
      AppSnackbar.show(
        message: AppStrings.markedAsUnread.tr,
        type: AppSnackbarType.info,
        actionLabel: AppStrings.undo.tr,
        onAction: () => markNoticeAsRead(notice.id),
      );
    } else {
      await markNoticeAsRead(notice.id);
    }
  }

  void onAttachmentTap(String url) {
    AppLogger.info('Attachment tapped: $url', tag: 'NoticeController');
    AppSnackbar.show(
      message: '${AppStrings.attachmentOpened.tr}: $url',
      type: AppSnackbarType.info,
    );
  }

  Future<void> toggleTheme() async {
    final nextDark = !isDarkMode.value;
    isDarkMode.value = nextDark;
    Get.changeThemeMode(nextDark ? ThemeMode.dark : ThemeMode.light);
    await _storageService.setThemeMode(nextDark ? 'dark' : 'light');
  }

  Future<void> toggleLanguage() async {
    final nextCode = languageCode.value == 'en' ? 'bn' : 'en';
    languageCode.value = nextCode;
    Get.updateLocale(
      nextCode == 'bn' ? const Locale('bn', 'BD') : const Locale('en', 'US'),
    );
    await _storageService.setLocaleCode(nextCode);
  }

  // Debug verification actions
  Future<void> simulateFiveSecondLoading() async {
    _repository.armFiveSecondDelayOnce();
    notices.clear();
    await loadNotices(showSkeleton: true);
  }

  Future<void> simulateLoadFailureOnce() async {
    _repository.armFailNextLoad();
    notices.clear();
    await loadNotices(showSkeleton: true);
  }

  void simulateReadFailureOnce() => _repository.armFailNextMarkRead();
  void simulateReadAllFailureOnce() => _repository.armFailNextMarkAllRead();

  Future<void> simulateEmptyOnce() async {
    _repository.armEmptyOnce();
    notices.clear();
    await loadNotices(showSkeleton: true);
  }
}
