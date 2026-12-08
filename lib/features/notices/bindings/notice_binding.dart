import 'package:get/get.dart';
import 'package:notice_101/features/notices/controllers/notice_controller.dart';
import 'package:notice_101/features/notices/repositories/notice_repository.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';

/// Feature-level GetX binding for the Notices screen.
class NoticeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NoticeController>(
      () => NoticeController(
        repository: Get.find<NoticeRepository>(),
        storageService: Get.find<LocalStorageService>(),
      ),
      fenix: true,
    );
  }
}
