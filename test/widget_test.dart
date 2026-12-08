import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_strings.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/controllers/notice_controller.dart';
import 'package:notice_101/features/notices/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/views/notice_view.dart';
import 'package:notice_101/services/network/dio_service.dart';
import 'package:notice_101/services/network/mock_notice_adapter.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late NoticeRepository repository;
  late LocalStorageService storage;

  Future<void> pumpNoticeApp(WidgetTester tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(402, 874),
        builder: (_, _) => GetMaterialApp(
          theme: AppTheme.light,
          translations: AppStrings(),
          locale: const Locale('en', 'US'),
          home: const NoticeView(),
        ),
      ),
    );
  }

  setUp(() async {
    Get.testMode = true;
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    storage = LocalStorageService(prefs: prefs);
    final dio = DioService(
      mockAdapter: MockNoticeAdapter(responseDelay: Duration.zero),
    );
    repository = NoticeRepository(dioService: dio, storageService: storage);
    Get.put<LocalStorageService>(storage);
    Get.put<DioService>(dio);
    Get.put<NoticeRepository>(repository);
  });

  tearDown(Get.reset);

  testWidgets('renders notices and expands notice in place on tap',
      (tester) async {
    Get.put<NoticeController>(
      NoticeController(repository: repository, storageService: storage),
    );

    await pumpNoticeApp(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Exam routine published'), findsOneWidget);

    await tester.tap(find.text('Exam routine published'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Mid-Term examination routine for Fall 2026'),
      findsOneWidget,
    );
  });

  testWidgets('shows error state with Retry button when load fails',
      (tester) async {
    repository.armFailNextLoad();
    Get.put<NoticeController>(
      NoticeController(repository: repository, storageService: storage),
    );

    await pumpNoticeApp(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
