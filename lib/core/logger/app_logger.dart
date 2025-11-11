/// 콘솔 기반 간단 로거
class AppLogger {
  const AppLogger();

  void info(String message) {
    // ignore: avoid_print
    print('[INFO] $message');
  }

  void error(String message, [Object? error, StackTrace? stackTrace]) {
    // ignore: avoid_print
    print('[ERROR] $message');
    if (error != null) {
      // ignore: avoid_print
      print('Cause: $error');
    }
    if (stackTrace != null) {
      // ignore: avoid_print
      print(stackTrace);
    }
  }
}
