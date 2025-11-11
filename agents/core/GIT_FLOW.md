# Git Flow Policy

## Branch Strategy

| 브랜치 | 용도 | 규칙 |
|--------|------|------|
| `main` / `master` | 운영(Production) 브랜치. 릴리스된 코드만 존재하며 항상 배포 가능한 상태를 유지합니다. | 직접 푸시 금지, `staging` 또는 `release`에서 검증된 PR만 머지 |
| `staging` / `release` / `qa` | 운영 배포 전 통합 검증 브랜치. QA·UAT·릴리스 후보 테스트를 수행합니다. | 배포 태그 후보는 먼저 여기서 승인 받고, 승인되면 `main`으로 머지 |
| `develop` | 개발 기본 브랜치. 일일 개발을 통합하고 다음 릴리스를 준비합니다. | 모든 기능 브랜치는 `develop`에서 분기/머지 |
| `feature/*` | 신규 기능, 개선 작업 | 네이밍: `<type>/<ticket>-<summary>` (`feat/123-login`, `fix/456-null-crash`) |
| `hotfix/*` | 운영 긴급 패치 | `main`에서 분기 → `main`, `staging`, `develop`에 모두 머지 |

> ℹ️ 브랜치 상태는 항상 CI 배지를 포함한 README 혹은 PR 설명으로 공유합니다.

## Commit 메시지 규칙

- **포맷**: `[feat|fix|docs|chore|refactor|test|ci|build|perf|style|revert] {명령형 요약}`
- **길이**: 요약 60자 이하, 본문은 문단 당 72자 wrap
- **내용**: “무엇을/왜” 중심, 구현 상세는 PR 본문에 보강
- **태그**: 티켓 연동 시 `Refs #123`, `Fixes #456` 사용

### 커밋 예시
```
[feat] Add Riverpod middleware for analytics

- Track page transitions via ref.listen
- Gate debug logs behind kDebugMode flag

Refs #321
```

```
[fix] Prevent null crash on token refresh

- Handle 401 retry path with guardAsync
```

> 하나의 커밋에는 한 가지 타입의 변경만 포함되도록 쪼갭니다.

## Pull & Push
- 작업 브랜치를 최신 상태로 유지하기 위해 `git pull --rebase origin develop`을 기본으로 사용합니다.
- 커밋을 푸시하기 전에 `flutter format`, `flutter analyze`, `flutter test`를 실행하고 실패 시 푸시를 중단합니다.
- Force push는 리뷰어와 합의된 리베이스 상황에서만 허용하며, `git push --force-with-lease`로 안전하게 수행합니다.

## Pull / Merge Request 가이드

| 항목 | 지침 |
|------|------|
| 제목 | `[feat] 로그인 화면 API 연동`처럼 커밋 태그와 요약을 재사용 |
| 템플릿 | 1) 변경 요약 2) 테스트 결과 3) 영향 범위 4) 제외/추후 작업 5) 체크리스트 순으로 작성 |
| 증빙 | 스크린샷/GIF(시각 변경), 로그/커버리지(로직 변경) 필수 첨부 |
| 리뷰 | 우선순위/리스크를 앞부분에 명시, Reviewer mention 필수 |
| 머지 조건 | CI All Green + 1명 이상 승인, QA 브랜치라면 QA 승인까지 확인 |

### MR 예시 구조
```
[feat] 로그인 화면 API 연동

## Summary
- OAuth 토큰 API 연결 및 오류 토스트 처리
- AsyncValue.guard 도입으로 로딩 상태 통일

## Tests
- flutter test --coverage (92%)

## Impact
- 로그인 → 대시보드 전환 경로

## Out of Scope
- 소셜 로그인 버튼 UI (추후 PR)
```

## Release 태깅
- `main`에 새로운 릴리스를 배포할 때는 `vX.Y.Z` 태그를 추가하고, `CHANGELOG`나 릴리스 노트 링크를 함께 남깁니다.
- 태그 커밋에는 배포 상태(예: “Play Store staged rollout 10%”)를 주석으로 기록해 추적성을 확보합니다.
