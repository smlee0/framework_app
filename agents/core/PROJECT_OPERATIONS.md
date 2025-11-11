> Based on: [CODE_CONVENTIONS.md](CODE_CONVENTIONS.md), [SERVER_CI_GUIDE.md](SERVER_CI_GUIDE.md)
> Scope: Flutter 전사 프로젝트 운영 규칙

# PROJECT_OPERATIONS

## 언어 정책
- 리포지토리 관련 문서, 이슈, PR 코멘트, 커밋 메시지는 모두 한국어로 작성합니다.
- 외부 참고자료를 인용할 때만 원문(영어 등)을 함께 표기하고, 요약/결론은 한국어로 설명합니다.
- 글로벌 협업 채널에 공유해야 하는 경우, 한국어 버전을 우선 작성한 뒤 필요 시 번역본을 덧붙입니다.

## 테스트 정책
- 새로운 모듈은 최소 80% 커버리지를 목표로 하며, 제약으로 인해 부족할 경우 PR 본문에 근거를 남깁니다.
- 비즈니스 로직은 `package:test`, 위젯은 `flutter_test`를 사용하며 테스트 파일은 `test/<feature>/<subject>_test.dart` 구조를 따릅니다.
- Arrange/Act/Assert 주석을 유지하고, 비동기 위젯 테스트는 `pump`/`pumpAndSettle` 호출을 명시해 플레이크를 줄입니다.
- CI 전에 `flutter test --coverage`를 로컬에서 실행하고, 실패 로그 없이 PR을 열지 않습니다.

## Commit & PR 가이드
- 커밋 메시지는 명령형으로 작성하며 `docs:`, `feat:`, `fix:` 등 스코프 프리픽스를 사용합니다.
- 커밋 본문에는 "왜" 변경했는지 중심으로 기술하고, 관련 티켓은 `Refs #123` 형태로 푸터에 추가합니다.
- PR은 요약, 테스트 결과(또는 미실행 사유), 시각적 변경일 경우 스크린샷/GIF를 포함합니다.
- 의도적으로 제외한 범위나 알려진 제약은 PR 섹션에 명시해 리뷰 범위를 고정합니다.

## 배포 운영
- 기능 Freeze 이후에는 [`DEPLOYMENT_GUIDE.md`](../app/DEPLOYMENT_GUIDE.md)의 체크리스트를 따라 버전 업데이트 → 테스트 → 빌드 → 태깅 순으로 진행합니다.
- QA/Prod 배포 전에는 `Smoke Test` 표를 그대로 복사해 PR 코멘트/릴리스 노트에 붙여 검증 내역을 기록합니다.
- 새 환경이나 명령이 필요하면 `DEPLOYMENT_GUIDE.md`를 우선 갱신하고, 상위 요약(`agents/README.md`)의 링크가 최신인지 확인합니다.
