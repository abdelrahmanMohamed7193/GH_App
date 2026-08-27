import 'dart:ui';
import 'package:easy_localization/easy_localization.dart' show AssetLoader;

import 'ar_lang.dart';
import 'en_lang.dart';

class CodegenLoader extends AssetLoader {
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) {
    return Future.value(
      mapLocales[locale.languageCode] ?? mapLocales[locale.toString()],
    );
  }

  static const Map<String, Map<String, dynamic>> mapLocales = {
    "ar": ArLang.ar,
    "en": EnLang.en,
  };
}
