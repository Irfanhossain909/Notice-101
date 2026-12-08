import 'package:get/get.dart';
import 'package:notice_101/features/notices/repositories/notice_repository.dart';
import 'package:notice_101/services/network/dio_service.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';

/// Global GetX binding registering application-lifetime singletons.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<DioService>(DioService(), permanent: true);
    Get.put<NoticeRepository>(
      NoticeRepository(
        dioService: Get.find<DioService>(),
        storageService: Get.find<LocalStorageService>(),
      ),
      permanent: true,
    );
  }
}
