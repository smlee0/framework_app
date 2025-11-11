/// 앱 전역에서 사용하는 상수 정의
class AppConstants {
  const AppConstants._();

  // 앱 정보
  static const String appName = 'Framework App';
  static const String appVersion = '1.0.0';

  // 배포 정보
  static const String androidBundleId = 'com.example.frameworkApp';
  static const String iosBundleId = 'com.example.frameworkApp';
  static const String playStoreUrl = 'https://play.google.com/store/apps/details?id=com.example.frameworkApp';
  static const String appStoreUrl = 'https://apps.apple.com/app/id0000000000';

  // 개발자 정보
  static const String developerName = 'Framework Team';
  static const String developerEmail = 'support@framework.app';

  // 로케일 설정
  static const String defaultLocale = 'ko';
  static const List<String> supportedLocales = <String>['ko', 'en'];

  // 네트워크 기본값
  static const Duration defaultNetworkTimeout = Duration(seconds: 10);

  // 스플래시 노출
  static const Duration defaultSplashDuration = Duration(milliseconds: 800);
}
