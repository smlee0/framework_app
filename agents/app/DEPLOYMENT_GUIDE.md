> Based on: [core/CODE_CONVENTIONS.md](../core/CODE_CONVENTIONS.md)
> Extended for: Flutter Quickstarter (framework_app)

# DEPLOYMENT_GUIDE

## 환경 매트릭스

| 환경 | 브랜치 | 배포 명령 | 대상 | 인증 정보 |
|------|--------|-----------|------|-----------|
| Dev | `develop` | `flutter run -d chrome` / `flutter build web --debug` | 내부 QA | `.env.development`, Firebase test app |
| QA/Staging | `staging` or `release` | `flutter build apk --release` + `firebase appdistribution:distribute` | QA 팀, Pilot 사용자 | `FIREBASE_TOKEN`, `FIREBASE_APP_ID`, `S3_STAGING_BUCKET` |
| Production | `main` | `flutter build apk --release` + `flutter build web --release` | 앱 스토어 / CDN | `PLAY_SERVICE_ACCOUNT`, `AWS_PROD_BUCKET`, `.env.production` |

## Release Checklist
1. **버전 업데이트**: `pubspec.yaml`의 `version` + `buildNumber`를 증가시키고 `CHANGELOG.md`에 항목 추가.
2. **문서 싱크**: 관련 규칙 변경 시 `agents/` 문서를 업데이트하고 `AGENTS.md`에 요약.
3. **의존성 정리**: `flutter pub get`, `dart run dart_code_metrics:metrics` 등 품질 도구 실행.
4. **테스트**: `flutter test --coverage`를 통과시키고 `coverage/lcov.info`를 업로드.
5. **보안 스캔**: `.env.*` 템플릿과 실제 시크릿 키 존재 여부 확인, 만료일을 체크리스트에 기록.
6. **빌드**: 
   ```
   flutter build apk --release --build-name=<x.y.z> --build-number=<n>
   flutter build web --release
   ```
7. **배포**: 
   - QA: `firebase appdistribution:distribute build/app/outputs/...apk --groups qa`
   - PROD: Play Console 업로드 + S3/CDN 동기화 스크립트 실행
8. **Smoke Test**: 배포 후 아래 표를 기준으로 기능 검증
9. **태깅**: `git tag vX.Y.Z && git push origin vX.Y.Z`

## Smoke Test 시나리오

| 시나리오 | 기대 결과 |
|----------|-----------|
| 로그인 → 대시보드 | 첫 화면까지 5초 이내 진입, 오류 토스트 없음 |
| 설정 → 테마 변경 | 재시작 없이 Theme 반영 |
| 알림 토글 | API 200 응답, 상태 persist |
| 오프라인 복귀 | 에러 배너 표시 후 네트워크 회복 시 자동 재시도 |

## Rollback Plan
- QA/Prod에서 치명적 결함 발생 시 즉시 `git revert <tag>`로 핫픽스 브랜치 생성.
- Firebase/Play 배포는 이전 빌드 아티팩트를 `firebase appdistribution:versions:disable` 또는 Play Console staged 롤백으로 되돌립니다.
- CDN/S3 업로드는 이전 버전을 `aws s3 sync s3://prod-backups/<version> s3://prod-current --delete` 명령으로 복구합니다.

## 자동화 훅
- GitHub Actions 워크플로(`.github/workflows/deploy.yml`)에서 다음 잡을 실행합니다.
  1. `setup_flutter` (caches `/tmp/flutter_unix` 등 로컬 SDK)
  2. `flutter test --coverage`
  3. `flutter build apk --release`
  4. `firebase appdistribution:distribute ...`
- CI 파이프라인에는 `FIREBASE_TOKEN`, `AWS_DEPLOY_BUCKET`, `PLAY_SERVICE_ACCOUNT` 등을 Organization Secret으로 주입하고, 실행 로그에 노출되지 않도록 Mask 처리합니다.

## 시크릿 정책
- `.env.production`, `.env.staging` 파일은 Git에 추적하지 않고, `scripts/fetch_env.sh`를 통해 Secret Manager에서 내려받습니다.
- 로컬 개발자는 `make env` (Secret Manager CLI) 또는 Vault export를 사용해 가져온 뒤, WSL과 Windows 경로 간 동기화를 맞춥니다.
