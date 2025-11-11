# Prompt Guide

## 필수 프롬프트 키
- **언어**: 모든 메시지·문서·커밋을 한국어로 작성합니다. _(참조: agents/core/PROJECT_OPERATIONS.md#언어-정책)_
- **프레임워크 규칙**: 공통 구조·명령어는 `agents/README.md#🧰-프레임워크-공통-규칙` 섹션을 먼저 확인하고, 세부 변경은 해당 링크된 문서를 따른다고 명시합니다.
- **상태관리**: Riverpod Stateless + ViewModel 패턴, `StateNotifierProvider.autoDispose`, `AsyncValue` 처리 규칙을 유지합니다. _(참조: agents/core/ARCHITECTURE_GUIDE.md#상태관리-규칙-riverpod-viewmodel)_
- **Git flow**: 브랜치 전략·커밋 태그·PR/태그 정책은 `agents/core/GIT_FLOW.md`에 따라 지시합니다.
- **충돌 해결**: 새 요구가 기존 규칙과 맞지 않을 경우 어느 문서를 기준으로 할지 먼저 확인하고, 결정 사항을 `AGENTS.md` 또는 관련 세부 문서에 기록합니다.
- **규칙 검증**: 작업 전 `agents/*` 전체에서 관련 문서를 우선 찾아 읽고, 일치 여부를 검증한 뒤 수정 지시를 내립니다.

## 명령 프롬프트 예시
- `pubspec.yaml`을 수정하면 `flutter pub get`을 바로 실행합니다. _(참조: agents/core/SETUP_GUIDE.md#4-실행--빌드--품질-명령)_
- UI 확인은 `flutter run -d chrome`으로 지시하고, 회귀 방지는 `flutter test --coverage`를 기본으로 요청합니다.
- 배포 준비나 릴리스 체크에는 `flutter build apk --release` 전에 버전 코드를 올리도록 함께 언급합니다.

## 테스트 · 커밋 체크
- 새 기능/버그픽스 후에는 테스트 실행 결과를 프롬프트에 요구하며, 커버리지 목표(80% 이상)를 상기시킵니다. _(참조: agents/core/PROJECT_OPERATIONS.md#테스트-정책)_
- 문서나 코드 규칙을 바꿀 때는 PR/커밋 프리픽스로 `docs:`를 지정하도록 안내합니다. _(참조: agents/core/PROJECT_OPERATIONS.md#commit--pr-가이드)_
- 브랜치 네이밍, rebase, 태깅 같은 절차는 `agents/core/GIT_FLOW.md` 항목을 명시적으로 참조합니다.

## 문서 편집 시 알림
- `agents/core/*`는 읽기 전용이므로 수정 요청 대신 `agents/app/` 문서를 확장하라고 지시합니다.
- 새 규칙을 도입할 경우, `agents/README.md`에 요약 섹션이 있는지 확인하고 필요 시 해당 섹션 링크를 업데이트하도록 프롬프트에 포함합니다.

## 참조 문서
- `agents/core/CODE_CONVENTIONS.md` — 포맷팅, 명명, 주석 등 코드 컨벤션
- `agents/core/ARCHITECTURE_GUIDE.md` — 엔트리→Feature 레이어 구조, Riverpod 상태관리 규칙
- `agents/core/PROJECT_OPERATIONS.md` — 언어/테스트/Commit·PR 정책
- `agents/app/DEPLOYMENT_GUIDE.md` — 릴리스 체크리스트·환경별 배포·시크릿 정책
- `agents/README.md` — 프레임워크 공통 규칙 요약 및 링크 허브
- `agents/core/SETUP_GUIDE.md` — 환경 준비, 명령어, 모바일 CLI 통합 가이드
- `agents/core/GIT_FLOW.md` — 브랜치·커밋·PR·릴리스 정책
