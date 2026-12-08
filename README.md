# Notice 101

**Notice 101** একটি স্টুডেন্ট নোটিশ বোর্ড Flutter অ্যাপ্লিকেশন, যেখানে শিক্ষার্থীরা প্রতিষ্ঠানের সব নোটিশ দেখতে, **All / Unread** ও ক্যাটাগরি অনুযায়ী ফিল্টার করতে, একই কার্ডের ভেতরে নোটিশ এক্সপ্যান্ড করে পড়তে এবং অপটিমিস্টিক রিড আপডেট (ব্যর্থ হলে স্বয়ংক্রিয় রোলব্যাক ও রিট্রাই স্ন্যাকবার সহ) ব্যবহার করতে পারেন।

---

## ১. প্রজেক্ট রান করার নির্দেশিকা ও প্রয়োজনীয় এনভায়রনমেন্ট (Run Guide & SDK Versions)

এই প্রজেক্টটি **Flutter + FVM** দিয়ে তৈরি। পিসিতে রান করার আগে নিচের ভার্সনগুলো নিশ্চিত করুন:

| টুল / SDK | প্রয়োজনীয় ভার্সন | নোট |
| :--- | :--- | :--- |
| **FVM (Flutter Version Management)** | ইনস্টল করা থাকতে হবে | `.fvmrc` অনুযায়ী প্রজেক্ট সেটআপ করা |
| **Flutter SDK** | `3.41.9` | FVM-এর মাধ্যমে ম্যানেজড |
| **Dart SDK** | `3.11.5` (`^3.11.5`) | Flutter `3.41.9`-এর সাথে যুক্ত |
| **Gradle** | `8.14.3` | `android/gradle/wrapper/gradle-wrapper.properties` |
| **Android Gradle Plugin (AGP)** | `8.11.1` | `android/settings.gradle.kts` |
| **Kotlin** | `2.2.20` | `android/settings.gradle.kts` |
| **Java / JDK** | `17` | `android/app/build.gradle.kts` |
| **Node.js / npm** | **প্রয়োজন নেই** | এটি একটি বিশুদ্ধ Flutter/Dart অ্যাপ্লিকেশন |
| **Environment File** | `.env` | টেমপ্লেট হিসেবে `.env.example` রয়েছে (Mock API ডিফল্ট) |

### পিসিতে প্রজেক্ট রান করার কমান্ড

```bash
# ১. প্রজেক্ট ডিরেক্টরিতে প্রবেশ করুন
cd notice_101

# ২. .env ফাইল প্রস্তুত করুন (যদি না থাকে)
cp .env.example .env

# ৩. FVM দিয়ে নির্ধারিত Flutter ভার্সন ইনস্টল ও সেট করুন
fvm install 3.41.9
fvm use 3.41.9

# ৪. সব প্যাকেজ ডাউনলোড করুন
fvm flutter pub get

# ৫. অ্যাপটি ডিভাইস বা ইমুলেটরে রান করুন
fvm flutter run

# ৬. কোড অ্যানালাইসিস ও টেস্ট চালান
fvm flutter analyze
fvm flutter test
```

> **নোট:** এই প্রজেক্টে `Dio` নেটওয়ার্ক লেয়ারের সাথে যুক্ত একটি `MockNoticeAdapter` ব্যবহার করা হয়েছে, তাই আলাদা কোনো ব্যাকএন্ড সার্ভার বা `npm` সার্ভার চালানোর প্রয়োজন নেই। `.env` ফাইলে থাকা ডিফল্ট কনফিগারেশনেই অ্যাপটি সম্পূর্ণভাবে কাজ করে।

---

## ২. অ্যাপের স্ক্রিনশট (Screenshots)

| নোটিশ লিস্ট (Light Mode) | ইন-প্লেস এক্সপ্যান্ডেড নোটিশ | ডার্ক মোড (Dark Mode) |
| :---: | :---: | :---: |
| <img src="screenshots/01_notice_list.png" width="240" alt="Notice List" /> | <img src="screenshots/02_notice_expanded.png" width="240" alt="Notice Expanded" /> | <img src="screenshots/03_dark_mode.png" width="240" alt="Dark Mode" /> |

---

## ৩. প্রজেক্টের ফোল্ডার ও ফাইল স্ট্রাকচার (Project Structure)

প্রজেক্টটি **Feature-Based Clean Architecture** অনুসরণ করে সাজানো হয়েছে, যাতে UI, স্টেট ম্যানেজমেন্ট, নেটওয়ার্কিং এবং লোকাল স্টোরেজ সম্পূর্ণ আলাদা থাকে:

```text
lib/
├── main.dart                                  # অ্যাপের এন্ট্রি পয়েন্ট; LocalStorageService ইনিশিয়ালাইজ করে
├── app/
│   ├── app.dart                               # রুট GetMaterialApp, ScreenUtilInit, থিম ও লোকেল সেটআপ
│   ├── bindings/
│   │   └── initial_binding.dart               # গ্লোবাল সিঙ্গেলটন (DioService, NoticeRepository) রেজিস্ট্রেশন
│   └── routes/
│       ├── app_routes.dart                    # সব রাউট নামের কনস্ট্যান্ট
│       └── app_pages.dart                     # GetPage এবং ফিচার বাইন্ডিং ম্যাপিং
│
├── core/
│   ├── constants/
│   │   ├── api_constants.dart                 # বেস URL, টাইমআউট এবং মক ডিলে কনস্ট্যান্ট
│   │   ├── app_assets.dart                    # অ্যাসেট পাথ কনস্ট্যান্ট
│   │   ├── app_colors.dart                    # ব্র্যান্ড ও সেমান্টিক কালার (#0891B2, #E6F6FA, #0F2530, #E5484D)
│   │   ├── app_sizes.dart                     # স্পেসিং, বর্ডার রেডিয়াস ও ফন্ট সাইজ টোকেন
│   │   └── app_strings.dart                   # ইংরেজি (en_US) ও বাংলা (bn_BD) অনুবাদ কী
│   ├── extensions/
│   │   └── context_extensions.dart            # থিম ও কালার স্কিমের শর্টকাট এক্সটেনশন
│   ├── helpers/
│   │   └── date_time_helper.dart              # সময় ফরম্যাটিং হেল্পার
│   ├── theme/
│   │   ├── app_theme.dart                     # থিম এন্ট্রি পয়েন্ট
│   │   ├── light_theme.dart                   # লাইট থিম কনফিগারেশন
│   │   └── dark_theme.dart                    # ডার্ক থিম কনফিগারেশন
│   └── utils/
│       └── app_logger.dart                    # ডিবাগ মোডে রঙিন স্ট্রাকচার্ড লগার
│
├── services/
│   ├── network/
│   │   ├── api_endpoints.dart                 # সব API এন্ডপয়েন্টের কেন্দ্রীয় তালিকা
│   │   ├── api_exceptions.dart                # DioException থেকে ইউজার-বান্ধব ApiException ম্যাপিং
│   │   ├── dio_service.dart                   # কেন্দ্রীয় Dio সিঙ্গেলটন (GET, POST, PUT, PATCH, DELETE)
│   │   ├── mock_notice_adapter.dart           # ৪টি এন্ডপয়েন্ট, ১২টি বাংলা-ইংরেজি নোটিশ ও ডিবাগ ফেইলিউর সুইচ
│   │   └── interceptors/
│   │       ├── logging_interceptor.dart       # রিকোয়েস্ট ও রেসপন্স লগিং ইন্টারসেপ্টর
│   │       └── error_interceptor.dart         # এরর লগিং ইন্টারসেপ্টর
│   └── storage/
│       └── local_storage_service.dart         # SharedPreferences ভিত্তিক পারসিস্টেন্ট স্টোরেজ সার্ভিস
│
├── shared/
│   └── widgets/                               # পুরো অ্যাপে পুনর্ব্যবহারযোগ্য UI কম্পোনেন্ট
│       ├── app_app_bar.dart
│       ├── app_button.dart
│       ├── app_empty_widget.dart
│       ├── app_error_widget.dart
│       ├── app_image.dart
│       ├── app_loading.dart
│       ├── app_shimmer.dart
│       ├── app_snackbar.dart
│       └── app_text.dart
│
└── features/
    └── notices/                               # Notices ফিচার মডিউল
        ├── bindings/
        │   └── notice_binding.dart            # NoticeController লেজি-লোডিং বাইন্ডিং
        ├── controllers/
        │   └── notice_controller.dart         # অপটিমিস্টিক আপডেট, রোলব্যাক, কনকারেন্সি ও স্টেট লজিক
        ├── models/
        │   └── notice_model.dart              # ইম্মিউটেবল NoticeModel ও API রেসপন্স মডেল
        ├── repositories/
        │   └── notice_repository.dart         # DioService ও LocalStorageService সমন্বয়কারী সিঙ্গেলটন রিপোজিটরি
        ├── views/
        │   └── notice_view.dart               # একক-স্ক্রিন স্টুডেন্ট নোটিশ বোর্ড UI
        └── widgets/
            ├── notice_card.dart               # ইন-প্লেস এক্সপ্যান্ডেবল কার্ড, সোয়াইপ টগল ও অ্যাটাচমেন্ট চিপ
            ├── notice_empty_state.dart        # খালি অবস্থা ও "You're all caught up" স্টেট
            ├── notice_filter.dart             # All / Unread ফিল্টার, Mark all read ও ক্যাটাগরি চিপস
            ├── notice_list.dart               # Pull-to-refresh সহ নোটিশ তালিকা
            └── notice_skeleton.dart           # শিমার লোডিং স্কেলেটন কার্ড
```

### স্ট্রাকচার মেইনটেইন করার নিয়ম
- **লেয়ার সেপারেশন:** `NoticeView` ও উইজেটগুলো কখনোই সরাসরি `DioService` বা রিপোজিটরি কল করে না; সব কাজ `NoticeController` এবং `NoticeRepository` এর মাধ্যমে হয়।
- **`setState()` মুক্ত UI:** পুরো অ্যাপে কোথাও `setState()` ব্যবহার করা হয়নি—সব রিঅ্যাক্টিভ আপডেট GetX (`Rx`, `Obx`, `GetView`) দিয়ে পরিচালিত হয়।
- **একক নেটওয়ার্ক ক্লায়েন্ট:** পুরো অ্যাপে কেবল একটি `DioService` ইনস্ট্যান্স ব্যবহার করা হয়েছে।

---

## ৪. ব্যবহৃত প্যাকেজসমূহ এবং ব্যবহারের কারণ (Packages Used)

| প্যাকেজ | ভার্সন | কেন ব্যবহার করা হয়েছে (বাংলায়) |
| :--- | :--- | :--- |
| **`get`** | `^4.6.6` | স্টেট ম্যানেজমেন্ট (`GetxController`, `.obs`, `Obx`), ডিপেন্ডেন্সি ইনজেকশন (`Bindings`, `Get.put`, `Get.lazyPut`), নেভিগেশন (`GetMaterialApp`), এবং ইংরেজি-বাংলা ট্রান্সলেশন (`Translations`) পরিচালনার জন্য। |
| **`dio`** | `^5.7.0` | শক্তিশালী HTTP নেটওয়ার্কিং ক্লায়েন্ট হিসেবে। ইন্টারসেপ্টর, টাইমআউট, কেন্দ্রীয় এরর হ্যান্ডলিং এবং `MockNoticeAdapter` (`HttpClientAdapter`) যুক্ত করে রিয়েল API-এর মতো মক ব্যাকএন্ড চালানোর জন্য। |
| **`shimmer`** | `^3.0.0` | নোটিশ লোড হওয়ার সময় কার্ডের আকৃতির সাথে মিল রেখে মসৃণ স্কেলেটন লোডিং অ্যানিমেশন (`NoticeSkeleton`) দেখানোর জন্য। |
| **`cached_network_image`** | `^3.4.1` | রিমোট ইমেজ ক্যাশিং, প্লেসহোল্ডার শিমার এবং নিরাপদ এরর ফলব্যাক প্রদানের জন্য (`AppImage` উইজেটে)। |
| **`shared_preferences`** | `^2.3.3` | নোটিশের পঠিত/অপঠিত অবস্থা (`is_read`), থিম মোড (Light/Dark) এবং ভাষা (English/Bangla) লোকাল ডিভাইসে সংরক্ষণ করার জন্য, যাতে অ্যাপ রিস্টার্ট করলেও স্টেট হারিয়ে না যায়। |
| **`flutter_screenutil`** | `^5.9.3` | বিভিন্ন স্ক্রিন সাইজ অনুযায়ী রেসপন্সিভ লেআউট ও স্কেলিং নিশ্চিত করার জন্য (`402x874` ডিজাইন সাইজ অনুযায়ী)। |
| **`cupertino_icons`** | `^1.0.8` | iOS স্টাইলের স্ট্যান্ডার্ড আইকন সাপোর্টের জন্য। |
| **`flutter_lints`** | `^6.0.0` | ডার্ট কোডের মান, লিন্টিং এবং বেস্ট প্র্যাকটিস বজায় রাখার জন্য (Dev Dependency)। |

---

## ৫. AI ইনস্ট্রাকশন ও প্রজেক্ট তৈরির সারসংক্ষেপ (AI Instructions Summary)

এই প্রজেক্টটি তৈরির জন্য AI-কে ধাপে ধাপে সুনির্দিষ্ট আর্কিটেকচারাল ও প্রোডাক্ট ডকুমেন্টেশন সরবরাহ করা হয়েছিল:

### প্রদত্ত ফাইল ও রিসোর্সসমূহ
1. **`AGENT.md`**: প্রজেক্টের মূল মাস্টার স্পেসিফিকেশন, যেখানে ২০টি ধাপে (Phase 01 থেকে Phase 09) পুরো অ্যাপের ফাংশনাল রিকোয়ারমেন্ট, কালার প্যালেট (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`), ৪টি API এন্ডপয়েন্ট, ১২টি নোটিশের স্কিমা, অপটিমিস্টিক UI ও রোলব্যাক নিয়ম, কনকারেন্সি সুরক্ষা, লোকাল পারসিস্টেন্স এবং টেস্টের শর্তাবলি দেওয়া ছিল।
2. **`docs/` আর্কিটেকচার রেফারেন্স ফাইলসমূহ**: প্রজেক্টে পূর্ব থেকে থাকা `README.md`, `routing.md`, `dependency_injection.md`, `service_call.md`, `repository.md`, `model.md`, `controller.md`, এবং `ui_binding.md` — যেগুলো থেকে GetX বাইন্ডিং, সিঙ্গেলটন রিপোজিটরি, `DioService`, এবং `AppLogger` ব্যবহারের কোডিং স্ট্যান্ডার্ড অনুসরণ করা হয়েছে।
3. **UI রেফারেন্স ইমেজ**: নোটিশ লিস্ট, ইন-প্লেস এক্সপ্যান্ডেড কার্ড, রোলব্যাক/রিট্রাই স্ন্যাকবার, এম্পটি স্টেট, এরর স্টেট এবং শিমার লোডিং স্কেলেটন ডিজাইনের ভিজ্যুয়াল রেফারেন্স।

### দেওয়া নির্দেশনার মূল সারসংক্ষেপ
- **UI-First ও একক স্ক্রিন ডিজাইন**: আলাদা ডিটেইলস স্ক্রিন না বানিয়ে নোটিশ কার্ডে ট্যাপ করলে জায়গাতেই এক্সপ্যান্ড হয়ে পূর্ণ টেক্সট দেখাবে এবং আনরিড নোটিশ তাৎক্ষণিকভাবে পঠিত হিসেবে চিহ্নিত হবে।
- **আর্কিটেকচার ও স্টেট ম্যানেজমেন্ট**: `setState()` ছাড়া সম্পূর্ণ GetX-ভিত্তিক ফিচার আর্কিটেকচার, কেন্দ্রীয় `DioService` + `MockNoticeAdapter` দিয়ে ৪টি এন্ডপয়েন্ট (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`) ইমপ্লিমেন্ট করা।
- **অপটিমিস্টিক আপডেট ও রোলব্যাক**: পঠিত মার্ক ব্যর্থ হলে পূর্বের আনরিড স্টেট ও কাউন্ট ফিরিয়ে আনা এবং `Retry` বাটনসহ স্ন্যাকবার দেখানো; ডাবল-ট্যাপ ও কনকারেন্ট রিকোয়েস্টের রেস কন্ডিশন রোধ করা।
- **পারসিস্টেন্স ও বোনাস ফিচার**: `SharedPreferences` দিয়ে রিস্টার্টের পরেও রিড স্টেট ধরে রাখা, ইংরেজি ও বাংলা ভাষা সাপোর্ট, Light/Dark থিম, ক্যাটাগরি ফিল্টার, সোয়াইপ-টু-টগল (Undo সহ), এবং অ্যাটাচমেন্ট চিপ যুক্ত করা।
- **যাচাই ও ডকুমেন্টেশন**: `docs/` ফোল্ডারে পূর্ণাঙ্গ টেকনিক্যাল ডকুমেন্টেশন, ইউনিট/রিপোজিটরি/উইজেট টেস্ট লেখা এবং `fvm flutter analyze` ও `fvm flutter test` চালিয়ে সব কিছু যাচাই করা।

---

## GitHub Actions CI/CD

This project uses a **manual-only** GitHub Actions setup for Android builds. Normal pushes to any branch, tags, and pull-request activity do not start a workflow or build. This keeps build execution under the maintainer’s control.

The **Build Android Release Artifacts** workflow (`.github/workflows/build-release.yml`) is the release-build workflow. It uses `workflow_dispatch`, so start it from **GitHub Repository → Actions → Build Android Release Artifacts → Run workflow**. Enter the branch name in the `ref` field (for example, `main`) and select **Run workflow**. The workflow checks out that latest committed ref, uses Flutter `3.41.9` and Temurin Java `17`, then runs `flutter pub get`, `flutter analyze`, `flutter test`, `flutter build apk --release`, and `flutter build appbundle --release`.

The resulting `app-release.apk` and `app-release.aab` are uploaded with `actions/upload-artifact@v6` as `app-release-apk` and `app-release-aab`, retained for 14 days. Download them from **Actions → successful workflow run → Artifacts**. No files are deployed or published outside GitHub. The workflow uses `actions/checkout@v6`, `actions/setup-java@v6`, `subosito/flutter-action@v2`, and `actions/upload-artifact@v6`; the upgraded GitHub-maintained actions use the supported Node 24 runtime.

`android/app/build.gradle.kts` currently has no release-keystore configuration and uses the Android debug signing configuration for release builds. Therefore, no GitHub signing secrets are required or referenced, and these release-named files are **not production-signed**. Do not add invented secrets. A future production-signing change requires an approved Gradle signing configuration first, followed by its exact credentials in **Settings → Secrets and variables → Actions**.

For troubleshooting, inspect the first failing step in the Actions log. Confirm that the selected `ref` exists, and fix dependency, analyzer, or test failures in source rather than disabling checks. See [the detailed CI/CD guide](docs/GITHUB_ACTIONS_CICD.md) for the full architecture, versions, security notes, and manual-build instructions.
