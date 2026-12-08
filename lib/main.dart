import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync<LocalStorageService>(
    () => LocalStorageService().init(),
    permanent: true,
  );
  runApp(const Notice101App());
}
