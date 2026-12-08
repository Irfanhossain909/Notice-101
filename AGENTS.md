# Repository Guidelines

## Project Structure & Module Organization

This is the Notice 101 Flutter application. Application code lives in `lib/`:

- `lib/main.dart` initializes the app and local storage.
- `lib/app/` contains the `GetMaterialApp`, routes, and dependency bindings.
- `lib/features/notices/` owns notice models, repository, controller, views, and feature widgets.
- `lib/core/` contains theme, constants, helpers, extensions, and utilities.
- `lib/services/` provides Dio networking (including `mock_notice_adapter.dart`) and persistence.
- `lib/shared/widgets/` contains reusable presentation components.

Place tests in `test/`, mirroring the layer or behavior under test. Read `README.md` and focused files in `docs/` before changing architecture or API behavior. Platform runners belong in `android/`, `ios/`, `linux/`, and `windows/`; do not edit generated `build/` or `.dart_tool/` output.

## Build, Test, and Development Commands

Use the Flutter version configured by FVM (`.fvmrc`):

```bash
cp .env.example .env       # create local configuration when needed
fvm flutter pub get        # install Dart packages
fvm flutter run            # run on a connected device or emulator
fvm flutter analyze        # apply configured static analysis
fvm flutter test           # run the complete test suite
```

Run `fvm flutter analyze` and `fvm flutter test` before submitting changes. The default mock adapter means local development does not require a backend.

## Coding Style & Naming Conventions

Follow `analysis_options.yaml` and `flutter_lints`; format Dart with `dart format .` (or your IDE formatter) using two-space indentation. Use `snake_case.dart` filenames, `PascalCase` types/widgets, and `camelCase` members. Keep UI reactive with GetX (`Rx`, `Obx`, `GetView`) rather than `setState()`. Views and widgets must call controllers; controllers coordinate repositories; repositories/services own storage and HTTP access. Keep endpoint and UI constants centralized in `lib/core/constants/` and `lib/services/network/api_endpoints.dart`.

## Testing Guidelines

Use `flutter_test`. Name test files `*_test.dart` and describe observable behavior, e.g. `marks unread notice as read on open`. Add or update controller/repository tests for state or persistence changes and widget tests for visible interaction changes. Keep mock-network scenarios deterministic via the existing adapter.

## Commit & Pull Request Guidelines

No Git history is available in this checkout, so use concise Conventional Commit-style subjects such as `feat: add category filter` or `fix: restore read state`. Keep commits focused. Pull requests should explain the user-visible change, list verification commands, link relevant issues, and include screenshots for UI changes. Call out configuration or API-contract changes explicitly; never commit `.env` secrets.
