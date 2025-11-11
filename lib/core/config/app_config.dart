/// 런타임 환경 구성 값을 보관하는 단순 모델
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
  });

  /// 예: local, dev, prod 등
  final String environment;

  /// API 기본 베이스 URL
  final String apiBaseUrl;

  /// 기본 로컬 설정
  factory AppConfig.local() {
    return const AppConfig(
      environment: 'local',
      apiBaseUrl: _defaultLocalApi,
    );
  }

  static const String _defaultLocalApi = 'https://example.com/api';
}
