/// 앱 전역에서 사용하는 오류 객체
class AppError implements Exception {
  const AppError._(this.message);

  factory AppError.network(String message) => AppError._(message);
  factory AppError.storage(String message) => AppError._(message);

  final String message;

  @override
  String toString() => 'AppError($message)';
}
