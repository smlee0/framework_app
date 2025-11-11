# framework_app

> 다중 플랫폼 Flutter 앱을 위한 내부 베이스 프레임워크  
> 하나의 코드베이스로 모바일 · 데스크톱 · 웹을 동시에 지원합니다.

---

## 📌 Key Facts

| 항목 | 내용 |
|------|------|
| 목적 | 신규 도메인 앱을 위한 스타터 킷, 필수 기능 뼈대 제공 |
| 주요 모듈 | 인증, 설정, 라우팅, 원격 구성, 상태 관리 |
| 플랫폼 | Android, iOS, Web, Windows (Desktop 확장 가능) |
| 구조 | 모듈식 `lib/` + 플랫폼별 쉘(`android/`, `ios/`, `web/`, `windows/`) |
| 규칙 문서 | `AGENTS.md`, `agents/core/*`, `agents/app/*` |

---

## 🧱 Architecture Overview

- **Core Layer (`lib/core`)**  
  공용 위젯, 테마, 네트워크/로깅 유틸리티. 모든 기능 모듈의 공통 의존성.

- **Feature Layer (`lib/features/*`)**  
  인증, 온보딩, 대시보드 등 도메인 기능을 캡슐화하여 재사용성과 테스트 용이성을 확보.

- **Infrastructure Hooks (`lib/services`, `lib/integration`)**  
  Firebase/GraphQL/REST를 교체 가능한 인터페이스로 추상화하여 다양한 백엔드에 맞춤 연동.

---

## 🚀 When to Use

1. 여러 앱이 같은 UI/UX 체계와 상태 관리 패턴을 공유해야 할 때  
2. 모바일·웹 릴리스를 동시에 계획하며, 린한 멀티 플랫폼 전략이 필요한 경우  
3. 공통 모듈(로그인, 알림, 배포 파이프라인 등)을 사내 제품군이 재사용해야 하는 조직

---

## 📚 Further Reading

- 운영 규칙, 빌드/테스트 명령, 보안 정책: `AGENTS.md`
- 전사 표준 및 확장 규칙: `agents/core/*`, `agents/app/*`
- 설계·디렉터리·네이밍 내부 위키: `agents/README.md` 참조

---

📢 **중요**: 루트 README는 소개/설명에 집중합니다. 실무 컨벤션과 세부 가이드는 반드시 `agents/` 문서를 확인하세요.
