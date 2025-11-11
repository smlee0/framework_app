# 🧭 Agents Directory Overview

`agents/` 폴더는 조직 공통 규범과 도메인별 확장 규칙을 모아두는 중앙 허브입니다. 모든 프로젝트는 여기서 규칙을 상속한 뒤, 필요한 지점만 최소한으로 오버라이드합니다.

---

## 📁 Directory Layout

```
agents/
 ├── core/        # 전사 공통 규칙 (수정 금지)
 ├── app/         # Flutter · 모바일 확장 규칙
 ├── backend/     # Spring Boot · API 확장 규칙
 ├── infra/       # AWS · CI/CD · 보안 컨벤션
 ├── design/      # UI · UX · 브랜드 시스템
 └── docs/        # 문서화 · 협업 프로세스
```

---

## ✍️ 변경 원칙

**손대지 말아야 할 영역**
- `agents/core/*` 문서와 이 README의 섹션/이모지 헤더/구조는 전사 표준이므로 직접 수정하지 않습니다.
- 다른 도메인(`backend/`, `infra/`, `design/`, `docs/`)의 규칙은 해당 조직 오너가 아닌 이상 변경하지 않습니다.

**프로젝트 맞춤 수정 허용**
- Flutter 특화 내용은 `agents/app/` 하위 문서에서 자유롭게 확장하되, 문서 상단에 `Based on: [core/... ]` 배너를 명시합니다.
- 프로젝트별 규칙 요약은 루트 `AGENTS.md`에 정리하고, 각 변경 PR 제목을 `docs: ...` 형식으로 등록합니다.
- 저장소 루트의 `/README.md`는 프로젝트 소개·배경·핵심 기능 설명만 담고, 컨벤션·명령어·운영 규칙은 모두 `agents/` 또는 별도 문서에 배치합니다.
- 문서 전반에서 특정 제품명을 언급하지 말고 공통 명칭 `framework_app` 또는 일반화된 표현만 사용합니다.
- 최상위 문서는 반드시 요약·내비게이션 역할만 맡기고, 세부 규칙이 필요하면 하위 문서를 추가한 뒤 상위 문서에서 해당 항목으로 진입 링크를 제공합니다.
- 프로젝트 진행 중 새 규칙이 기존 `agents/*` 내용과 충돌하면 먼저 어떤 문서를 기준으로 할지 결정을 요청하고, 합의 결과를 `AGENTS.md` 혹은 관련 문서에 기록합니다.

---

## 🧱 core/ (공통 규칙)

모든 프로젝트가 반드시 준수해야 하는 최소 기준입니다. 파일 이름은 도메인 키워드를 그대로 사용하고, 우선순위는 `core/PREVIEW.md`에서 제공합니다.

| 순서 | 파일 | 내용 |
|------|------|------|
| 1 | [CODE_CONVENTIONS.md](core/CODE_CONVENTIONS.md) | 포맷팅, 명명, 주석 등 코드 컨벤션 |
| 2 | [ARCHITECTURE_GUIDE.md](core/ARCHITECTURE_GUIDE.md) | 앱 엔트리, 구조, 상태관리 규칙 |
| 3 | [PROJECT_OPERATIONS.md](core/PROJECT_OPERATIONS.md) | 언어/테스트/Commit·PR 운영 규칙 |
| 4 | [SETUP_GUIDE.md](core/SETUP_GUIDE.md) | 환경 준비, 명령어, 모바일 CLI |
| 5 | [SERVER_CI_GUIDE.md](core/SERVER_CI_GUIDE.md) | 서버/CI 파이프라인 및 시크릿 정책 |
| 6 | [GIT_FLOW.md](core/GIT_FLOW.md) | 브랜치 전략, 커밋/PR/태깅 정책 |

> 📌 **Directory Standard, Git Convention, Security Policy** 등 추가 문서는 조직 위키와 연동 예정이며, 동일한 명명 규칙을 따릅니다.
> 📚 우선순위 요약은 [core/PREVIEW.md](core/PREVIEW.md)를 참고하세요.

---

## 🧩 확장 규칙 개요

| 디렉터리 | 역할 |
|-----------|------|
| app/ | Flutter 아키텍처, 테마, 상태관리, 플랫폼 채널 가이드 |
| backend/ | 패키지 구조, REST 스타일, 데이터 모델 규칙 |
| infra/ | 배포 전략, CI/CD 파이프라인, 접근 제어 정책 |
| design/ | 컬러 토큰, 컴포넌트, 타이포, 간격 시스템 |
| docs/ | 문서 템플릿, 리뷰 프로세스, 브랜칭 전략 |

---

## 🧠 운영 규칙

1. `core`를 먼저 읽고 이해한다.  
2. 필요한 영역(`app/` 등)에만 확장 문서를 추가하고, 문서 상단에 기반 파일을 명시한다.  
3. 모든 변경은 Pull Request로 관리하며, 커밋 메시지는 `docs: update core/ARCHITECTURE_GUIDE.md` 등 관련 문서를 명시한다.  
4. 새 프로젝트는 `core` → 해당 도메인 → 프로젝트 맞춤 규칙 순으로 상속해 시작한다.

---

## 🧰 프레임워크 공통 규칙

| 영역 | 탑-레벨 원칙 | 상세 문서 |
|------|--------------|-----------|
| 언어 · 문서화 | 모든 산출물은 한국어를 기본으로 하고, 외부 인용 시 원문과 요약을 병기 | [core/PROJECT_OPERATIONS.md#언어-정책](core/PROJECT_OPERATIONS.md#언어-정책) |
| 구조 · 모듈 구성 | `lib/`↔`test/` 트리 일치, 플랫폼 셸은 통합 훅만 변경 | [core/ARCHITECTURE_GUIDE.md](core/ARCHITECTURE_GUIDE.md) |
| 상태관리 · 아키텍처 | Riverpod `StateNotifier` + ViewModel 조합을 표준으로 사용 | [core/ARCHITECTURE_GUIDE.md#상태관리-규칙-riverpod-viewmodel](core/ARCHITECTURE_GUIDE.md#상태관리-규칙-riverpod-viewmodel) |
| 빌드 · 테스트 · 배포 | `flutter pub get/run/test/build` 시퀀스를 기본 검증 루틴으로 삼음 | [core/SETUP_GUIDE.md](core/SETUP_GUIDE.md), [core/PROJECT_OPERATIONS.md#테스트-정책](core/PROJECT_OPERATIONS.md#테스트-정책) |
| 코딩 스타일 | Dart 2-space, null-safety, `snake_case`/`UpperCamelCase`/`lowerCamelCase` 조합 유지 | [core/CODE_CONVENTIONS.md](core/CODE_CONVENTIONS.md) |
| Commit · PR | 명령형 메시지 + `docs:` 프리픽스, 테스트 증빙 필수, 시각 변경 시 캡처 첨부 | [core/PROJECT_OPERATIONS.md#commit--pr-가이드](core/PROJECT_OPERATIONS.md#commit--pr-가이드) |

---

## ✅ 적용 예시

```
framework_app/
 ├── agents/
 │   ├── core/                 # 읽기 전용
 │   │    ├── CODE_CONVENTIONS.md
 │   │    ├── PROJECT_OPERATIONS.md
 │   │    └── ARCHITECTURE_GUIDE.md
 │   └── app/
 │        ├── THEME_SYSTEM.md
 │        └── DEPLOYMENT_GUIDE.md
 └── AGENTS.md                 # 상속/확장 규칙 요약
```

AGENTS.md 예시:
```
# Prompt Guide
- 언어: 한국어 고정 (링크)
- 상태관리: core/ARCHITECTURE_GUIDE.md#상태관리-규칙-riverpod-viewmodel 참조
- 테스트: flutter test --coverage 요구
```

---

## 🏁 기억해야 할 것

- `core/`는 기준, 확장 폴더는 도메인별 커스터마이징 레이어입니다.
- Flutter 앱을 위한 변경은 모두 `agents/app/`에 모으고, 루트 `AGENTS.md`에서 추적합니다.
- 공통 구조를 유지하면서 필요한 부분만 확장하면 프로젝트 간 일관성과 속도를 동시에 확보할 수 있습니다.
