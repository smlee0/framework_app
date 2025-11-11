# CODE_CONVENTIONS — 스타일 · 명명 · 주석 통합 규칙

> `CODE_STYLE`, `NAMING_RULES`, `COMMENT_GUIDE` 내용을 통합한 전사 표준입니다.  
> Flutter/Dart 프로젝트는 본 문서를 참조하고, 확장이 필요하면 `agents/app/*`에 별도 규칙을 추가합니다.

---

## 1. 포맷팅 & 린팅

| 항목 | 규칙 |
|------|------|
| 포맷터 | `dart format lib test` 또는 `flutter format .` (커밋 전에 필수) |
| 줄 길이 | 최대 100자. Widget 트리는 의미 있는 블록에서 개행 |
| Trailing comma | 컬렉션/위젯 파라미터에 적극 사용 |
| Lints | `analysis_options.yaml` 준수, `// ignore:`는 PR 설명에 근거 필요 |

`flutter analyze` 실패 상태에서는 병합하지 않습니다.

## 2. 언어 기능 사용

- Null safety 옵트아웃 금지, `late` 사용 시 초기화 시점을 주석으로 명시합니다.
- `var`는 의미가 명확할 때만 허용하고, 나머지는 명시적 타입을 작성합니다.
- `async` 함수 내 fire-and-forget 호출은 `unawaited()`로 감싸고 이유를 주석으로 남깁니다.
- `dynamic`/`Object?` 사용 시 구체화가 어려운 근거를 코드 리뷰에 제시합니다.

## 3. Import 순서

1. `dart:` 표준 라이브러리  
2. 써드파티 패키지 (`package:flutter`, `package:riverpod`)  
3. 내부 패키지 (`package:framework_app/...`)

그룹 사이에 빈 줄을 넣고, 상대 경로 import는 금지합니다.

## 4. 위젯 구성

- Widget 함수는 빌더 내부에서 상태를 생성하지 말고 Provider/Controller를 상단에서 주입합니다.
- “Layout → Block → Atom” 순으로 분리하고 200줄 이상 위젯은 파일을 나눕니다.
- 접근성 속성(`Semantics`, `Tooltip`, `alt`)을 항상 지정합니다.

## 5. 상태 & 테스트 요구사항

- 전역 상태 도구는 프로젝트당 하나만 사용하고(Riverpod 권장) 혼용하지 않습니다.
- `StateNotifier` → `State` → `Widget` 파일 순서를 유지하며, 상태는 Freezed/불변으로 작성합니다.
- Provider override는 엔트리포인트(`main_*.dart`)에서만 수행합니다.
- 모든 로직/상태 클래스에 최소 1개의 단위 테스트를 작성하고, Widget 테스트는 `pumpApp` 헬퍼를 사용합니다.
- 테스트 이름은 `shouldDescribeBehavior_WhenCondition` 형식을 따릅니다.
- 리뷰 체크리스트: 포맷터/린터 실행, 의존성 업데이트 여부, 상태/위젯 분리, 테스트 증빙.

> 상세 상태관리 패턴은 `agents/core/ARCHITECTURE_GUIDE.md`의 “상태관리 규칙” 섹션을 참조하세요.

## 6. 파일 & 디렉터리 명명

| 항목 | 규칙 | 예시 |
|------|------|------|
| Dart 파일 | `snake_case.dart` | `profile_header.dart` |
| 테스트 | `<원본>_test.dart` | `profile_header_test.dart` |
| Feature 폴더 | `lib/features/<feature>` | `lib/features/auth` |
| Shared 폴더 | `lib/core`, `lib/services`, `lib/common_widgets` |  |

`test/` 경로는 `lib/` 구조를 그대로 미러링합니다.

## 7. 타입/Provider 명명

| 타입 | 패턴 | 예시 |
|------|------|------|
| 클래스/Enum | `UpperCamelCase` | `UserProfile`, `ThemeModeNotifier` |
| Widget | `<Feature><Role><Widget>` | `AuthLoginPage` |
| State | `<Feature><Context>State` | `AuthLoginState` |
| Notifier | `<Feature><Context>Notifier` | `AuthLoginNotifier` |
| DTO | `<Resource>Dto` | `UserDto` |
| Provider | `<feature><role>Provider` | `authLoginProvider` |
| Route Name | `/feature/action` | `/auth/login` |
| Navigator Key | `<Scope>NavigatorKey` | `rootNavigatorKey` |

## 8. 변수/메서드/리소스

- 변수·메서드는 `lowerCamelCase`, 비공개 멤버는 `_` prefix.
- Boolean은 `is/has/can/should` 접두사를 사용합니다.
- Stream/Provider는 타입을 접미사로 명시(`authStateProvider`).
- 리소스 명명:
  - 이미지 `img_<feature>_<state>.png`
  - 아이콘 `ic_<purpose>_<size>.svg`
  - 애니메이션 `ani_<feature>_<state>.json`
  - 색상 토큰 `AppColors.primary`
  - 번역 키 `feature.section.key`
- Markdown: `NN_TOPIC.md`(core), `feature_topic.md`(app).  
  스크립트: `scripts/<verb>_<target>.sh`.

## 9. 주석 & 문서화 원칙

| 원칙 | 설명 |
|------|------|
| Why 중심 | 코드 의도, 트레이드오프, 제약을 명사형으로 정리 |
| 문장 종료 규칙 | 모든 주석은 **명사형 표현**으로 종료하고, 마침표/느낌표/물음표·서술형 어미(`…한다/…이다`)를 사용하지 않음 |
| 중복 금지 | 코드로 명확한 정보는 반복하지 않음 |
| 최신성 | 구현 변경 시 같은 PR에서 주석도 수정 |
| Traceable TODO | `// TODO(ISSUE-ID): 설명` 형식, 2스프린트 이상 방치 금지 |

## 10. DartDoc 패턴

```dart
/// Short summary sentence.
///
/// Longer explanation if needed.
/// {@template auth-login}
/// - [param] 설명
/// - Throws [AuthException] when ...
/// {@endtemplate}
class AuthLoginService {
  /// {@macro auth-login}
  Future<void> signIn({required String email, required String password});
}
```

- 공개 클래스/함수/extension은 `///`를 작성하고, 템플릿(`{@template}`)을 활용해 중복을 줄입니다.

## 11. 지역 주석 & TODO

| 상황 | 포맷 | 예시 |
|------|------|------|
| 비즈니스 규칙 | `// rule: ...` | `// rule: 선물 수령은 1일 1회 제한 규칙` |
| 성능 고려 | `// perf: ...` | `// perf: 리스트 1,000개 이하 시 정렬 수행 조건` |
| 해킹/임시 | `// hack: ...` | `// hack: API v2 출시 전 임시 처리 조건` |

- TODO: `// TODO(FRAMEWORK-123): 메시지`
- FIXME는 프로덕션 버그로 간주하며 Jira/이슈 링크를 반드시 포함합니다.
- 2스프린트 이상 미해결 TODO는 `agents/app/ROADMAP.md`에 옮깁니다.

## 12. 언어와 문체

- 모든 주석은 한국어로 작성하고 **명사형 표현**으로만 마무리합니다. (예: `초기화 엔트리 포인트`, `전역 Provider 등록 위치`)
- 약어/비속어 금지, 외래어가 필요하면 괄호로 한글 설명을 병기합니다.
- 번역 문맥이 필요하면 `l10n` 키나 정책 문서 링크를 남깁니다.

---

필요 시 프로젝트별 확장은 `agents/app` 디렉터리에 전용 문서를 추가해 관리합니다.
