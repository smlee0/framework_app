# 08_SERVER_CI_GUIDE — 빌드/배포 환경 표준

> framework_app을 서버 또는 CI에서 빌드/배포할 때 따라야 하는 공통 규칙입니다. OS 및 명령어 세팅은 [SETUP_GUIDE.md](SETUP_GUIDE.md)와 함께 사용하세요.

---

## 1. 런타임 이미지 & 캐시

| 항목 | 규칙 |
|------|------|
| 베이스 이미지 | Ubuntu 22.04 LTS 또는 macOS Runner (Xcode 최신) |
| Flutter 설치 | `/opt/flutter`에 압축 해제 후 `flutter precache --web --linux --windows` 실행 |
| Java | Temurin 17, `JAVA_HOME=/usr/lib/jvm/temurin-17-jdk-amd64` |
| Node | 18.x (Web 빌드/도구용) |
| 캐시 | `~/.pub-cache`, `build/` 폴더를 CI 캐시에 등록 |

---

## 2. 환경 변수 & 시크릿

- `.env.staging`, `.env.production`은 Secret Manager에서 가져오고, CI에서는 `cat "$ENV_FILE" > .env.production` 방식으로 주입.
- Android 서명: `ANDROID_KEYSTORE`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`.
- iOS 배포: `APP_STORE_CONNECT_API_KEY`, `APP_STORE_CONNECT_ISSUER`.
- Web/CDN: `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_DEPLOY_BUCKET`.

모든 시크릿은 워크플로 파일에서 직접 노출하지 말고, 환경 변수로 전달합니다.

---

## 3. 표준 파이프라인 단계

1. **Checkout & Flutter 설치**
   ```yaml
   - uses: actions/checkout@v4
   - uses: subosito/flutter-action@v2
     with:
       channel: 'stable'
   ```
2. **의존성 & 품질**
   ```bash
   flutter pub get
   flutter analyze
   flutter test --coverage
   ```
3. **빌드**
   - Web: `flutter build web --release`
   - Android: `flutter build apk --release`
   - iOS: `flutter build ipa --export-options-plist ios/ExportOptions.plist`
4. **아티팩트 업로드**
   - GitHub Actions: `actions/upload-artifact`
   - AWS/Firebase: CLI 또는 전용 액션 사용
5. **배포/릴리스 노트**
   - Play Console: `r0adkll/upload-google-play` 액션
   - TestFlight: `fastlane pilot upload`

---

## 4. 브랜치 & 승인 정책

| 브랜치 | 역할 |
|--------|------|
| `main` | 배포 완료, 태그 `vX.Y.Z` |
| `develop` | QA/통합, 자동 배포 없음 |
| `feature/*` | 이슈 기반 작업, 테스트 후 `develop` 병합 |

배포 파이프라인은 `main` 태그 기준으로만 실행하도록 제한합니다.

---

## 5. 로그 & 모니터링

- 빌드 로그는 30일 보관, 실패 시 Slack/Teams로 알림.
- Codecov 또는 SonarCloud로 커버리지/품질 리포트를 업로드합니다.

---

## 6. 장애 대응

| 상황 | 조치 |
|------|------|
| 빌드 실패 | `flutter doctor -v` 출력, `pub cache repair` 실행 |
| 시크릿 누락 | 파이프라인 중단 후 비밀 주입 단계 확인, Rotation 필요 시 보안팀 요청 |
| 배포 실패 | 아티팩트 보존 후 재시도, 릴리스 태그 롤백 |

추가 세부 정책은 각 프로젝트의 `agents/app/DEPLOYMENT_GUIDE.md`에서 확장합니다.
