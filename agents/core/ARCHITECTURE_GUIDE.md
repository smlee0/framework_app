# ARCHITECTURE_GUIDE

## 개요
- `framework_app`은 `main.dart` → `ProviderScope` → `FrameworkApp` → Feature Router 순서로 부팅되며, 모든 화면은 Riverpod ViewModel을 통해 상태를 주입받습니다.
- 공용 설정과 테마는 `lib/core/`에서 다루고, 데이터/도메인/프레젠테이션 레이어는 `lib/data`, `lib/domain`, `lib/presentation`으로 수평 분리합니다.
- 본 문서는 디렉터리 책임, 상태관리 규칙, 테스트 전략을 한 번에 제공합니다.

## 루트 구조

```
framework_app/
 ├── agents/                # 공통/확장 가이드
 ├── lib/                   # 앱 코드
 ├── test/                  # lib/ 미러 테스트
 ├── android/               # Android 플랫폼 쉘
 ├── ios/                   # iOS/macOS 플랫폼 쉘
 ├── web/                   # Web 쉘
 ├── windows/               # Windows 쉘
 ├── analysis_options.yaml  # Lint 설정
 ├── pubspec.yaml
 ├── README.md              # 소개 전용
 └── AGENTS.md              # 적용 규칙 요약
```

**생성 규칙**
- 새 프로젝트는 `flutter create --platforms=android,ios,web,windows`로 스캐폴드를 생성한 뒤 `agents/` 디렉터리를 복사합니다.
- `README.md`는 소개/배경만, 컨벤션은 AGENTS와 `agents/` 문서에 기록합니다.

## `lib/` 표준 디렉터리

### 디렉터리 아키텍처
```
lib/
 ├── bootstrap/                   # 앱 엔트리 & 초기화
 │    ├── main.dart               # 단일 엔트리 (dart-define으로 환경 분기)
 │    ├── app_initializer.dart    # Firebase, Logger, Remote Config 등 초기 설정
 │    └── provider_scope.dart     # ProviderScope + 글로벌 overrides
 │
 ├── shell/                       # AppShell + 1회성 UI
 │    ├── app_shell.dart          # MaterialApp.router, Theme, Locale, Router 연결
 │    ├── routes/                 # GoRouter/AutoRoute 선언
 │    ├── theme/                  # ThemeData, typography
 │    ├── localization/           # locale delegates, 언어 리소스 훅
 │    └── splash/                 # 앱 실행 시 한 번만 노출되는 화면 (필요 시)
 │
 ├── core/                        # 순수 인프라 (비즈니스 로직 없음)
 │    ├── config/                 # EnvConfig, AppConstants
 │    ├── network/                # Dio Client, Interceptor, Retry
 │    ├── storage/                # SharedPrefs, SecureStorage wrapper
 │    ├── logger/                 # Crashlytics, Debug logger
 │    ├── error/                  # AppError, Exception mapper
 │    ├── utils/                  # DateUtil, Formatter, Validator
 │    └── widgets/                # 공통 UI(AppButton, Dialog 등)
 │
 ├── shared/                      # Feature 간 공유 도메인/서비스
 │    ├── domain/                 # 전역 Entity, UseCase
 │    ├── data/                   # Repository interface/공용 구현, mappers/
 │    ├── provider/               # 전역 Provider registry
 │    └── service/                # Analytics, Push, RemoteConfig wrapper
 │
 ├── features/                    # Vertical Slice (data/domain/presentation)
 │    └── <feature>/
 │         ├── data/              # dto, repository_impl, sources/
 │         ├── domain/            # entity, usecase, validator
 │         └── presentation/
 │              ├── viewmodel/    # StateNotifier/AsyncNotifier
 │              ├── state/        # Freezed 상태
 │              ├── ui/           # Page/Screen (ConsumerWidget)
 │              └── components/   # Feature 전용 UI 조각
 │
 ├── services/ (optional)         # Firebase/Push/RemoteConfig 어댑터
 │
 └── l10n/                        # intl ARB + 생성 코드
```

## `test/` 구조

```
test/
 ├── core/
 ├── features/
 │    └── <feature>/
 │         ├── data/
 │         ├── domain/
 │         └── presentation/
 └── support/     # mocks, fixtures, golden utils
```

- `test` 경로는 `lib` 구조를 그대로 미러링하며, Golden은 `test/goldens/<feature>/`에 저장합니다.
- 공용 테스트 헬퍼는 `test/support/`에 배치하고, `diff <(tree lib) <(tree test)`로 구조를 검증합니다.

## 자산 · 환경 경로

| 경로 | 용도 |
|------|------|
| `assets/branding/` | 로고, 일관된 브랜드 이미지 |
| `assets/illustrations/` | Lottie/SVG |
| `assets/translations/` | `intl` 또는 `arb` 파일 |
| `.env.*` | 환경 변수 (Git 미추적) |

`pubspec.yaml`의 `assets:` 항목은 최상위 폴더 단위로만 등록합니다.

## 생성/확장 절차

1. `flutter create`로 스캐폴드 작성.
2. `agents/core` 전체 복제, 필요 시 `agents/app` 확장.
3. `lib/` 하위에 `core`, `features`, `data/domain/presentation` 템플릿 생성.
4. `AGENTS.md`에서 상속/확장 규칙을 명시.
5. 새 Feature 추가 시 동일 구조를 복제하고 문서 링크를 최신화합니다.

## 구조 검증 체크리스트

| 항목 | 확인 방법 |
|------|-----------|
| `lib/` 구조 일치 | `tree lib -L 2` 결과 검토 |
| 테스트 미러링 | `diff <(tree lib/features -d) <(tree test/features -d)` |
| 자산 경로 | `pubspec.yaml`과 실제 폴더 비교 |
| agents 링크 | `agents/README.md`에서 새 문서가 연결되었는지 확인 |

## 런타임 흐름
```
┌────────────┐    runApp     ┌────────────────┐    home/navigation    ┌─────────────────────┐
│  main.dart │ ───────────▶ │ ProviderScope  │ ────────────────────▶ │   FrameworkApp      │
└────────────┘               └────────────────┘                       └──────────┬──────────┘
                                                                               ▼
                                                                      Feature Router / Shell
                                                                               ▼
                                                                    <feature>Page (ConsumerWidget)
                                                                               ▼
                                                           ViewModel(StateNotifier) ↔ AsyncValue State
                                                                               ▼
                                                                     Repository / Data Source
```

## 레이어 책임
| 디렉터리 | 역할 | 작성 규칙 |
|----------|------|-----------|
| core | 전역 설정/테마/DI/공용 위젯 | 비즈니스 로직 금지, 재사용 가능 단위만 배치 |
| data | Repository, Source, DTO → Entity 매핑 | 에러는 `AppError` 계층으로 변환 |
| domain | Entity, Freezed State, UseCase | 외부 패키지 의존 금지, 추상 Repository만 참조 |
| presentation | ViewModel + UI 위젯 | 아래 상태관리 규칙을 준수하고 `AsyncValue`를 직접 바인딩 |

- ViewModel은 `StateNotifierProvider.autoDispose`를 기본으로 하고, 상태 규칙은 본 문서 하단 섹션을 따른다.
- 각 레이어는 위 방향으로만 의존하며, `presentation`에서 `data` 모듈을 직접 참조하지 않는다.

## 구조도 해석 가이드
1. **엔트리**: `main.dart`에서 `ProviderScope`를 초기화하고, 환경별 override는 여기서만 수행한다.
2. **앱 셸**: `lib/core/app.dart`는 MaterialApp, Theme, Router를 선언만 하고 비즈니스 로직을 포함하지 않는다.
3. **Feature 분리**: 기능별 폴더는 동일한 `data/domain/presentation` 구조를 유지해 `lib/`와 `test/`를 1:1로 매핑한다.
4. **DI 흐름**: 모든 의존성은 Riverpod Provider 또는 생성자 주입으로 전달한다. 전역 싱글톤이나 static access는 허용하지 않는다.

## 확장 체크리스트
- 새 Feature 추가 시 위 구조 트리를 그대로 복제하고, ViewModel/State는 Freezed + AsyncValue 패턴을 따른다.
- Router(예: GoRouter 추가 예정)는 `lib/core/router/`에서 선언하고, Feature에서는 route constant만 노출한다.
- 공용 위젯/Theme 컴포넌트는 `lib/core/`에 배치해 재사용하며, 개별 Feature에서 수정하려면 `core` 변경 PR을 선행한다.
- 테스트는 `test/features/<feature>/`에서 같은 폴더 구조를 맞추고, ViewModel 테스트로 상태 전이를 검증한다 (`flutter test --coverage` 기준 80% 이상).

---

# 상태관리 규칙 (Riverpod ViewModel)

## 선택 기준
- 화면 당 상태는 `StateNotifier` + Riverpod 패턴으로 고정한다.
- 전역 싱글톤은 금지하고, 반드시 `ProviderScope` 주입을 거친다.

## 규칙
- 상태 모델은 Freezed 등 불변 클래스로 정의하고 `copyWith`로만 갱신한다.
- 비동기 흐름은 `AsyncValue<T>` 표준을 사용하며, 예외는 `AppError`로 감싼다.
- Provider override는 환경별 엔트리포인트(`main_development.dart` 등)로 한정한다.

## ViewModel 패턴
- `<Feature>ViewModel extends StateNotifier<<Feature>State>` 형태를 유지하고, Provider는 `StateNotifierProvider.autoDispose`를 기본으로 사용한다.
- ViewModel 내부에서는 BuildContext/Widget 의존을 금지하고, 필요한 의존성은 생성자 혹은 Provider를 통해 주입한다.
- 메서드는 명령형 이름(`submitForm`, `loadDetail`)을 사용하며 `Future<void>` 또는 결과 타입을 반환해 호출부 제어를 돕는다.
- Provider 네이밍은 `<feature>ViewModelProvider`로 통일하고, 파라미터 필요 시 `StateNotifierProvider.family`를 사용한다.

## 위젯 작성 가이드
- 화면은 `ConsumerWidget`/`HookConsumerWidget`을 기본으로 하고, 로컬 state가 반드시 필요한 경우에만 `StatefulHookConsumerWidget`을 허용한다.
- UI는 `ref.watch`로 상태를 구독하고, 액션은 `ref.read(provider.notifier)`로 위임한다.
- 비즈니스 로직·네트워크 호출은 ViewModel에 두며, 공용 위젯이 provider를 직접 접근해야 한다면 상위에서 의존성을 주입한다.

## 비동기 처리
- ViewModel은 `state = const AsyncLoading();` → `AsyncData`/`AsyncError` 순으로만 갱신한다.
- 예외 핸들링 시 `AsyncValue.guard` 또는 공용 헬퍼를 사용하고, `AppError.from(e)`로 메시지를 정규화한다.
- 중복 실행을 막기 위해 `if (state.isLoading) return;` 패턴이나 cancelable 연산을 적용한다.
- UI는 `state.when(data: …, loading: …, error: …)` 패턴으로 분기하며, 로딩/에러 표현을 공용 컴포넌트로 통일한다.
- `FutureProvider`/`StreamProvider`는 일회성 읽기에만 사용하고, 액션이 필요한 경우 ViewModel을 우선한다.

## 테스트
- ViewModel 테스트는 `ProviderContainer(overrides: …)`로 작성하고, 외부 의존성은 Fake/Mock Provider로 치환한다.
- 비동기 테스트는 `fakeAsync` 또는 `pumpEventQueue`로 완료 시점을 보장하며, `expect`로 상태 전이를 명시적으로 검증한다.
