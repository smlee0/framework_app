# SETUP_GUIDE — 환경 준비 · 명령어 · CLI 통합

> `SETUP_OVERVIEW`, `SETUP_COMMANDS`, `SETUP_WINDOWS_ANDROID`, `SETUP_MACOS_IOS`, `MOBILE_CLI_REFERENCE` 내용을 하나로 합친 문서입니다.  
> 최초 환경 구성부터 OS별 세팅, 실행/빌드 명령, 모바일 CLI 치트시트까지 본 문서만 따르면 됩니다.

---

## 1. 공통 준비물

| 항목 | 권장 버전 | 메모 |
|------|-----------|------|
| Flutter SDK | 3.22.x (stable) | `flutter --version`으로 확인 |
| Dart SDK | Flutter 번들 | 별도 설치 불필요 |
| Java | Temurin JDK 17 | Android 빌드용 |
| Android Studio / Xcode | 최신 안정판 | 플랫폼 별도 빌드 필수 |
| Node.js | 18 이상 | Web 빌드/스크립트 |
| Melos | ^4 (옵션) | 모노레포 시 사용 |

환경 변수 예시:
```bash
export FLUTTER_HOME=~/tools/flutter
export PATH="$FLUTTER_HOME/bin:$PATH"
```

## 2. 로컬 기본 세팅

1. 저장소 클론  
   `git clone <repo-url> framework_app && cd framework_app`
2. Flutter 채널 고정  
   `flutter channel stable && flutter upgrade`
3. 의존성 설치  
   `flutter pub get`
4. 플랫폼 준비  
   - Android: `flutter doctor --android-licenses`
   - iOS: `cd ios && pod install && cd -`
   - Web: `flutter config --enable-web`
5. 환경 파일 & 코드 생성  
   - `cp .env.example .env.development`
   - `flutter pub run build_runner build --delete-conflicting-outputs`
6. 실행 전 `flutter doctor`로 상태를 점검합니다.

## 3. OS별 상세 절차

### 3.1 Windows + Android

| 항목 | 내용 |
|------|------|
| OS & 필수 도구 | Windows 11 22H2+, Flutter SDK 3.22.x, Git for Windows, Android Studio, Temurin JDK 17 |
| 환경 변수 | `FLUTTER_HOME`, `ANDROID_HOME`, PATH에 `bin`, `platform-tools` 추가 |
| 가상화 | BIOS에서 VT-x/AMD-V 활성화 → Hyper-V, Virtual Machine Platform, Windows Hypervisor Platform을 켜고 재부팅 |
| SDK Manager | API 34 이상 설치, `Android SDK Build-Tools`, `Platform-Tools`, `Emulator`, `NDK (25.2.9519653)` 선택 |
| 에뮬레이터 | Device Manager에서 Pixel 6 API 34 생성 → `flutter emulators --launch <id>` |
| 빌드 순서 | `flutter doctor --android-licenses` → `flutter pub get` → `flutter run -d emulator-5554` → `flutter build apk --release` |
| 문제 해결 | `cmdline-tools` 누락 시 SDK Manager에서 설치, 권한 문제 시 관리자 PowerShell, 장치 연결 실패 시 `adb kill-server && adb start-server` |

### 3.2 macOS + iOS

| 항목 | 내용 |
|------|------|
| OS & 필수 도구 | macOS Sonoma 14.x, Xcode 최신 안정판, Flutter SDK 3.22.x, Cocoapods 1.13+, Homebrew |
| 환경 변수 | `export FLUTTER_HOME=$HOME/tools/flutter` |
| iOS Toolchain | Xcode 설치 → `sudo xcode-select --switch ...` → `sudo xcodebuild -license` → `sudo gem install cocoapods -n /usr/local/bin && pod repo update` |
| 프로젝트 준비 | `cd ios && pod install && cd -` → `flutter build ios --simulator` → `open ios/Runner.xcworkspace` |
| 실행/배포 | 시뮬레이터 `open -a Simulator && flutter run -d "iPhone 15"` / 실기기 `flutter run -d <device>` / IPA `flutter build ipa --export-options-plist ios/ExportOptions.plist` |
| macOS 타깃 | `flutter config --enable-macos-desktop` → `flutter build macos` (필요 시 Notarization) |
| 문제 해결 | `pod install` 실패 시 `brew install cocoapods` 후 `pod repo update`, 서명 오류 시 Xcode 계정 재로그인, 시뮬레이터 정리 `xcrun simctl delete unavailable` |

## 4. 실행 · 빌드 · 품질 명령

| 목적 | 명령 |
|------|------|
| iOS 시뮬레이터 실행 | `flutter run -d ios` |
| Android 에뮬레이터 실행 | `flutter run -d emulator-5554` |
| Web 디버그 실행 | `flutter run -d chrome` |
| macOS 앱 실행 | `flutter run -d macos` |
| Web 릴리스 빌드 | `flutter build web --release` |
| Android APK 릴리스 | `flutter build apk --release` |
| iOS IPA 아카이브 | `flutter build ipa --export-options-plist ios/ExportOptions.plist` |
| 포맷팅 | `dart format lib test` |
| 정적 분석 | `flutter analyze` |
| 전체 테스트 | `flutter test` |
| 커버리지 | `flutter test --coverage && genhtml coverage/lcov.info -o coverage/html` |
| Flutter 채널 고정 | `flutter channel stable && flutter upgrade` |
| Android 라이선스 동의 | `flutter doctor --android-licenses` |
| Web 지원 활성화 | `flutter config --enable-web` |
| CocoaPods 설치 | `sudo gem install cocoapods -n /usr/local/bin` |
| Melos 설치 | `dart pub global activate melos` |
| 환경 파일 생성 | `cp .env.example .env.development` |
| build_runner 실행 | `flutter pub run build_runner build --delete-conflicting-outputs` |
| Secret Manager 예시 | `gcloud secrets versions access latest --secret=framework-app-env > .env.production` |

## 5. 모바일 CLI 치트시트

### 5.1 Flutter & 플랫폼 빌드
| 목적 | 명령 |
|------|------|
| 런타임 확인 | `flutter doctor -v` |
| Android 디버그 실행 | `flutter run -d emulator-5554` |
| iOS 시뮬레이터 실행 | `flutter run -d "iPhone 15"` |
| Web 실행 | `flutter run -d chrome` |
| Android App Bundle | `flutter build appbundle --release` |
| macOS 빌드 | `flutter build macos` |

### 5.2 Android CLI (adb/gradle)
| 목적 | 명령 |
|------|------|
| 기기 목록 | `adb devices -l` |
| 로그 확인 | `adb logcat -s flutter:D Framework:D` |
| 앱 설치/제거 | `adb install -r build/app/outputs/flutter-apk/app-release.apk` / `adb uninstall com.example.framework_app` |
| 스크린샷 | `adb exec-out screencap -p > screenshot.png` |
| Gradle 빌드/정리 | `cd android && ./gradlew assembleRelease` / `./gradlew clean` |

### 5.3 iOS/macOS CLI (xcodebuild, simctl)
| 목적 | 명령 |
|------|------|
| 시뮬레이터 목록/부팅 | `xcrun simctl list devices` / `xcrun simctl boot "iPhone 15"` |
| 로그 | `xcrun simctl spawn booted log stream --predicate 'subsystem == "com.apple.coreanimation"'` |
| 앱 설치/실행 | `xcrun simctl install booted build/ios/iphonesimulator/Runner.app` / `xcrun simctl launch booted com.example.frameworkApp` |
| IPA 검증 | `xcrun altool --validate-app --file app.ipa --type ios --apiKey ...` |
| Notarization | `xcrun notarytool submit app.zip --apple-id ...` |

### 5.4 배포 & 유틸리티
| 목적 | 명령 |
|------|------|
| Firebase App Distribution | `firebase appdistribution:distribute app-release.apk --app <app_id>` |
| Play Console | `bundletool build-apks --bundle app-release.aab --output app.apks` |
| Fastlane Pilot | `fastlane pilot upload --ipa build/ios/ipa/framework_app.ipa` |
| S3 업로드 | `aws s3 sync build/web s3://framework-app-web --delete` |
| 번역 추출 | `flutter gen-l10n` |
| 아이콘/스플래시 | `flutter pub run flutter_launcher_icons:main` / `flutter pub run flutter_native_splash:create` |

## 6. 서버/CI 요약

- Flutter를 `/opt/flutter`에 설치 후 `flutter precache --web --linux --windows`.
- 필수 시크릿: `.env.staging/.production`, Android keystore, App Store Connect API 키, AWS 배포 자격.
- 표준 파이프라인: `flutter pub get` → `flutter analyze` → `flutter test --coverage` → `flutter build web --release` → `flutter build apk --release`.
- GitHub Actions 스니펫:
  ```yaml
  - uses: subosito/flutter-action@v2
    with:
      channel: 'stable'
  - run: flutter pub get
  - run: flutter test --coverage
  - run: flutter build web --release
  - run: flutter build apk --release
  ```
- 세부 정책은 `agents/core/SERVER_CI_GUIDE.md`를 참고합니다.

## 7. 문제 해결

| 상황 | 조치 |
|------|------|
| 빌드 캐시 손상 | `flutter clean && flutter pub get` |
| Cocoapods 오류 | `sudo gem install cocoapods -n /usr/local/bin` 후 `pod repo update` |
| Android NDK 미스매치 | `sdkmanager --install "ndk;25.2.9519653"` |
| CI 디스크 부족 | `rm -rf ~/.pub-cache` 후 재시도 |
| Code signing 오류 | Xcode 계정 재로그인, `ios/ExportOptions.plist` 확인 |
| 디바이스 연결 실패 | `adb kill-server && adb start-server` 또는 `xcrun simctl delete unavailable` |

---

추가 OS/플랫폼 규칙이 필요하면 본 문서를 확장하거나 `agents/app` 하위에 도메인별 세부 가이드를 추가하세요.
