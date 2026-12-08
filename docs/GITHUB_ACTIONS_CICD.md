# GitHub Actions CI/CD

## 1. Project CI/CD Overview

GitHub Actions is GitHub's workflow runner. This project uses it to create downloadable Android build artifacts without publishing to Google Play, Firebase, or another service. The pipeline is intentionally manual: a developer decides when to validate a committed ref and generate an APK/AAB.

In this repository, continuous integration is represented by the workflow's dependency, analysis, and test checks. Continuous delivery stops at uploading artifacts to the workflow run; no store deployment or GitHub Release publishing is configured.

## 2. CI/CD Architecture

Normal code pushes and pull requests are not build triggers. A developer starts the workflow and supplies the branch or tag to build.

```mermaid
flowchart TD
    A[Developer pushes code] --> B[GitHub repository]
    B --> C[No Android build: no push or PR trigger]
    D[Developer opens Actions] --> E[Build Android Release Artifacts]
    E --> F[Enter ref and select Run workflow]
    F --> G[Checkout selected ref]
    G --> H[Set up Java 17 and Flutter 3.41.9]
    H --> I[flutter pub get]
    I --> J[flutter analyze and flutter test]
    J --> K[Build release APK]
    K --> L[Build release AAB]
    L --> M[Upload GitHub Actions artifacts]
    M --> N[Download APK and AAB from workflow run]
```

GitHub Release creation is not part of this flow.

## 3. Repository Structure

```text
.github/
  workflows/
    build-release.yml          # Manual Android release build
docs/
  GITHUB_ACTIONS_CICD.md       # This operational and maintenance guide
README.md                      # Concise CI/CD entry point
```

Only `build-release.yml` is a GitHub Actions workflow. `README.md` links developers to this document; it does not configure CI/CD.

## 4. Workflow Configuration

| Item | Actual configuration |
| --- | --- |
| Workflow | `Build Android Release Artifacts` |
| File | `.github/workflows/build-release.yml` |
| Trigger | `workflow_dispatch` only |
| Input | Required string `ref`, default `main` |
| Job | `build-release` / `Build APK and AAB` |
| Runner | `ubuntu-latest` |
| Permissions | `contents: read` |
| Outputs | Release APK and AAB artifacts |

`workflow_dispatch` displays **Run workflow** in GitHub Actions. Enter a committed branch name such as `main` (or a tag) in `ref`; `actions/checkout` receives that exact value through `ref: ${{ inputs.ref }}`. GitHub's Actions UI hosts the workflow definition from the default branch, while the job checks out the requested ref for the build.

There are no `push`, `pull_request`, `pull_request_target`, or `schedule` events. Consequently, pushing code, opening a pull request, or creating a tag does not start an Android build.

## 5. Build Environment

| Component | Version or source |
| --- | --- |
| Flutter | `3.41.9`, pinned in `.fvmrc` and supplied by `subosito/flutter-action@v2` |
| Dart | Project SDK constraint `^3.11.5` in `pubspec.yaml` |
| Java | Temurin JDK `17`, supplied by `actions/setup-java@v6` |
| Android Gradle Plugin | `8.11.1` in `android/settings.gradle.kts` |
| Kotlin plugin | `2.2.20` in `android/settings.gradle.kts` |
| Gradle | `8.14.3` in `android/gradle/wrapper/gradle-wrapper.properties` |
| Android SDK levels | Not explicitly pinned: `compileSdk`, `minSdk`, and `targetSdk` use Flutter-managed values |
| NDK | Not explicitly pinned: `flutter.ndkVersion` |

The workflow uses `actions/checkout@v6`, `actions/setup-java@v6`, `subosito/flutter-action@v2`, and `actions/upload-artifact@v6`. Flutter caching is enabled. The workflow does not install a separate Android SDK version; Flutter/Gradle resolve the Android tooling required by the configured Flutter version.

## 6. Complete Android Build Process

The `build-release` job runs these commands in order:

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

There is no formatting command in the workflow. Analysis and tests fail the job before artifact uploads occur. An APK is directly installable on compatible Android devices; an AAB is an Android App Bundle intended for distribution systems that generate device-specific APKs. This workflow creates both but does not distribute either outside GitHub.

The expected output files are:

| Build | Output path |
| --- | --- |
| Release APK | `build/app/outputs/flutter-apk/app-release.apk` |
| Release AAB | `build/app/outputs/bundle/release/app-release.aab` |

## 7. GitHub Actions Artifacts

Artifacts are files retained with an individual workflow run. After each successful release job, `actions/upload-artifact@v6` uploads:

| Artifact | Source file | Retention |
| --- | --- | --- |
| `app-release-apk` | `build/app/outputs/flutter-apk/app-release.apk` | 14 days |
| `app-release-aab` | `build/app/outputs/bundle/release/app-release.aab` | 14 days |

To download them, open **Repository → Actions → Build Android Release Artifacts → a successful run**. In **Artifacts**, select `app-release-apk` or `app-release-aab`; GitHub downloads each artifact as an archive. Use the run history in the same workflow page to access prior successful builds while their retention period has not expired.

## 8. GitHub Releases and Version Management

GitHub Release publishing is **not implemented**. The workflow has no release-creation action, release asset upload, tag-generation logic, version input, or duplicate-tag protection. `pubspec.yaml` currently defines application version `1.0.0+1`, but the workflow neither changes nor derives release labels from it.

The only distribution output is GitHub Actions artifacts. Create and manage GitHub Releases or version tags separately if the project later needs them; that is outside the current implementation.

## 9. Android Signing and Security

`android/app/build.gradle.kts` has no production signing configuration. Its `release` build type explicitly uses `signingConfigs.getByName("debug")`. No `key.properties`, `.jks`, or `.keystore` file exists under `android/`.

Therefore, the workflow requires no GitHub Secrets and produces release-named artifacts signed with the Android debug key. They are **not production-signed** and must not be represented as production releases.

No secret is referenced in the YAML. For a future production-signing implementation, an approved Gradle signing configuration must first define the exact property names and preserve the intended key identity. Only then should matching values be added through **Repository → Settings → Secrets and variables → Actions → New repository secret** and consumed without printing them. Do not commit a keystore or password. The current `.gitignore` excludes `.env` and generated build directories, but it does not contain a generic `*.jks`, `*.keystore`, or `key.properties` rule; add explicit ignore rules before introducing local signing files.

## 10. GitHub Repository Configuration

No repository configuration beyond enabling GitHub Actions is required for the present workflow. The job declares `permissions: contents: read`; this is sufficient for checkout and dependency/build work. `GITHUB_TOKEN` is not referenced explicitly, and no elevated permissions are requested.

To verify availability, ensure `.github/workflows/build-release.yml` is committed to the repository's default branch, then open **Repository → Actions**. Select **Build Android Release Artifacts** to view run history and the **Run workflow** control. No repository secrets need to be created for the current debug-signed configuration.

## 11. Developer Operations Guide

### Normal Code Push

Commit and push normally:

```bash
git add <files>
git commit -m "your change"
git push origin <branch>
```

This does not trigger a workflow because the only trigger is `workflow_dispatch`.

### Manual Build

1. Open the GitHub repository and choose **Actions**.
2. Select **Build Android Release Artifacts**.
3. Click **Run workflow**.
4. Enter the desired, already-pushed branch name in `ref` (for example, `main`), or enter a tag.
5. Click **Run workflow** and open the new run to monitor its job log.
6. After success, open the run's **Artifacts** section and download both artifact archives.

### Release Management

There is no release-management automation. A manual run produces artifacts only; it does not create a GitHub Release, tag, or published asset.

### Previous Build Access

Open the same workflow in **Actions**, select an older successful run, then download any listed artifacts before their 14-day retention expires.

## 12. CI/CD Maintenance Guide

Keep workflow and project settings compatible as a set. When changing Flutter, update `.fvmrc` first, verify the Dart constraint and Android tooling locally, then change `flutter-version` in the workflow in the same review. When changing Java, validate it against the Gradle, AGP, and Kotlin versions declared in Android configuration before updating `java-version`.

Maintain action majors deliberately: read each action's release notes, verify GitHub-hosted or self-hosted runner compatibility, then test a manual run. If Gradle, flavors, or Flutter output conventions change, update both upload paths and this document. Never re-enable event triggers just to test a workflow; use **Run workflow**.

Before merging any CI/CD change, verify:

- [ ] Only `workflow_dispatch` appears under `on` for Android builds.
- [ ] `ref` is still passed to `actions/checkout`.
- [ ] Flutter, Java, AGP, Gradle, and Kotlin remain compatible.
- [ ] `flutter analyze`, `flutter test`, APK, and AAB commands match the intended build.
- [ ] Artifact names, paths, and retention are correct.
- [ ] No secrets, keystores, or passwords are logged or committed.
- [ ] README and this guide reflect the YAML exactly.
- [ ] A manual GitHub Actions run succeeds before relying on the change.

## 13. Troubleshooting

| Symptom | Practical response |
| --- | --- |
| Workflow or **Run workflow** is missing | Commit `build-release.yml` to the default branch, then refresh **Actions**. |
| Selected ref cannot be checked out | Enter an existing, pushed branch or tag name in `ref`. |
| Flutter setup or dependency resolution fails | Confirm `3.41.9` remains available and that `pubspec.lock` is consistent with `pubspec.yaml`; reproduce with FVM locally. |
| Java/Gradle or Android build error | Check the Java 17, Gradle 8.14.3, AGP 8.11.1, and Kotlin 2.2.20 compatibility set before changing a version. |
| Analysis or tests fail | Fix the project failure; do not suppress validation in the workflow. |
| APK/AAB path is missing | Read the build step log, then verify the Flutter build command and artifact path still match the project's build output. Uploads use `if-no-files-found: error`. |
| No downloadable artifact | The build or upload step failed, or the run/artifact is older than 14 days. Inspect the upload step and run a new manual build if needed. |
| Production signing is required | It is not configured. Establish approved Gradle signing and exact secrets first; do not treat the current debug-signed files as production artifacts. |

GitHub Release permission errors and duplicate version-tag errors are not applicable to the current workflow because it does not create releases or tags.

## 14. Security and Best Practices

Use the existing least-privilege `contents: read` permission. Keep workflow inputs limited to repository refs and review changes to `on:` carefully so automatic triggers are not introduced accidentally. Use artifacts only for their 14-day retention window and avoid treating them as a permanent binary repository.

Keep action majors current only after reviewing compatibility, keep signing material outside Git, and add explicit ignore rules before any keystore is introduced. If production signing is added in the future, use GitHub Actions secrets, decode credentials only during the job, avoid command echoing, and keep the release identity stable.

## 15. Current Implementation Status

| Capability | Status | Evidence / limitation |
| --- | --- | --- |
| Manual workflow triggering | Implemented | `workflow_dispatch` in `build-release.yml` |
| Automatic push builds disabled | Implemented | No `push` trigger |
| Automatic pull-request builds disabled | Implemented | No pull-request trigger |
| Flutter environment setup | Implemented | Flutter `3.41.9` via `subosito/flutter-action@v2` |
| Java environment setup | Implemented | Temurin Java `17` via `actions/setup-java@v6` |
| APK generation | Implemented | `flutter build apk --release` |
| AAB generation | Implemented | `flutter build appbundle --release` |
| Artifact upload | Implemented | Two `actions/upload-artifact@v6` steps |
| Artifact retention | Implemented | 14 days per artifact |
| GitHub Release publishing | Not Implemented | No release creation or asset-upload step |
| Version management | Not Implemented | No version input, tag creation, or version enforcement |
| Production Android signing | Requires Manual Configuration | Release build currently uses debug signing |
| GitHub Secrets | Not Implemented | No secrets are required or referenced by the current workflow |
