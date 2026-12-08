# GitHub Actions CI/CD

## 1. Introduction

GitHub Actions builds Android artifacts for this Flutter project only. It does not publish to an app store, Firebase, server, or other external platform.

## 2. CI/CD Architecture

The single Android workflow is manual-only. A build starts only after a user selects **Run workflow** in GitHub Actions and provides a branch or tag. Normal pushes and pull requests do not run validation or build jobs.

## 3. Workflow File Structure

- `.github/workflows/build-release.yml` is **Build Android Release Artifacts**. It validates the selected ref, builds the release APK and AAB, and uploads both artifacts.

## 4. Trigger Configuration

`build-release.yml` uses `workflow_dispatch` only. Its required `ref` input (default `main`) is passed to checkout as `ref: ${{ inputs.ref }}`. There are no `push`, pull-request, schedule, or other automatic triggers.

## 5. Build Environment

The workflows use Flutter `3.41.9` from `.fvmrc`, with the project-declared Dart SDK constraint `^3.11.5`, and Temurin Java `17`. Android configuration uses Gradle `8.14.3`, Android Gradle Plugin `8.11.1`, Kotlin `2.2.20`, and Flutter-managed `compileSdk`, `minSdk`, and `targetSdk` values.

## 6. Build Steps

The workflow checks out the selected ref, runs `flutter pub get`, `flutter analyze`, and `flutter test`, then runs `flutter build apk --release` and `flutter build appbundle --release`.

## 7. GitHub Actions Methods

The workflow uses `actions/checkout@v6`, `actions/setup-java@v6`, `subosito/flutter-action@v2`, and `actions/upload-artifact@v6`. The upgraded GitHub-maintained actions use the Node 24 runtime; `setup-java@v4` is deprecated.

## 8. Android Signing

`android/app/build.gradle.kts` has no release-keystore configuration; its release build type uses `signingConfigs.debug`. No keystore file or `key.properties` file exists, and the workflows therefore use no signing secrets. The release-named APK/AAB are debug-signed, not production-signed. Do not add placeholder secrets.

For future production signing, first approve and add an Android Gradle configuration that preserves the intended signing identity and defines exact property names. Only then create the matching secrets at **Repository → Settings → Secrets and variables → Actions → New repository secret** and update the workflow to consume them without printing values.

## 9. Artifact Management

The release workflow uploads `build/app/outputs/flutter-apk/app-release.apk` as `app-release-apk` and `build/app/outputs/bundle/release/app-release.aab` as `app-release-aab`. Artifacts are retained for 14 days and are available at **Actions → successful Build Android Release Artifacts run → Artifacts**.

## 10. Manual Build Instructions

1. Push the workflow files to GitHub; this alone starts no build.
2. Open the repository’s **Actions** tab.
3. Select **Build Android Release Artifacts**.
4. Choose **Run workflow**, enter the committed branch name in `ref` (for example, `main`), then click **Run workflow**.
5. When the run succeeds, download both artifacts from its **Artifacts** section.

## 11. Troubleshooting

Check the first failed workflow step. Dependency failures require a valid lockfile/dependency graph; analyzer or test failures must be fixed in source rather than bypassed. If checkout fails, verify the supplied `ref` exists. If artifact upload fails, confirm the corresponding release build completed and the output paths above were not changed.

## 12. Security

The workflows grant only `contents: read`, never log credentials, and upload artifacts only to GitHub Actions. `.env`, generated build output, and potential local signing files remain ignored. GitHub execution has not been performed from this checkout; run the workflow manually after pushing to verify the GitHub-hosted environment.
