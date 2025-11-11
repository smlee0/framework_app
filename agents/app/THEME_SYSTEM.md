> Based on: [core/CODE_CONVENTIONS.md](../core/CODE_CONVENTIONS.md)
> Extended for: Flutter Quickstarter (framework_app)

# THEME_SYSTEM

## 팔레트
| Token | Light | Dark |
|-------|-------|------|
| primary | #4F46E5 | #6366F1 |
| secondary | #0EA5E9 | #38BDF8 |
| neutralBg | #F8FAFC | #0F172A |

## 구조
- `lib/core/theme/app_theme.dart`에서 `ThemeData`를 생성하고, 서브 테마(텍스트, 버튼 등)는 분리된 함수로 관리합니다.
- 색상/간격/타이포 토큰은 `lib/core/theme/tokens.dart`에 상수로 정의합니다.

## 컴포넌트 가이드
- ElevatedButton → `AppButton.primary`, `AppButton.ghost` 등 래퍼 위젯을 사용합니다.
- 다크 모드는 시스템 설정을 기본으로 따르며, 사용자 토글 시 `ThemeModeNotifier`에 저장합니다.

## 에셋
- 로고/아이콘은 `assets/branding/` 폴더에 SVG로 저장하고, `flutter_svg`를 사용해 로드합니다.
