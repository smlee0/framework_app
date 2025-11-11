import 'package:flutter/widgets.dart';

import '../../core/config/app_constants.dart';

/// 향후 `l10n/` 연동 시 사용할 delegate 및 locale 목록 정리
class LocalizationSupport {
  const LocalizationSupport._();

  static const List<LocalizationsDelegate<dynamic>> delegates = <LocalizationsDelegate<dynamic>>[];

  static List<Locale> get supportedLocales =>
      AppConstants.supportedLocales.map(Locale.new).toList(growable: false);
}
