/// DateTime 관련 공통 헬퍼
class DateTimeUtil {
  const DateTimeUtil._();

  static String formatYyyyMmDd(DateTime date) {
    final yyyy = date.year.toString().padLeft(4, '0');
    final mm = date.month.toString().padLeft(2, '0');
    final dd = date.day.toString().padLeft(2, '0');
    return '$yyyy-$mm-$dd';
  }
}
