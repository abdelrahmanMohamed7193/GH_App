import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app_services/local_services/cache_helper.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit() : super(_getSavedLocale());

  static Locale _getSavedLocale() {
    final savedLanguage = CacheHelper.getData(key: 'language');
    if (savedLanguage != null && savedLanguage is String) {
      return Locale(savedLanguage);
    }
    return const Locale('ar');
  }

  Future<void> changeLanguage(BuildContext context, Locale locale) async {
    await CacheHelper.saveData(key: 'language', value: locale.languageCode);
    if (context.mounted) {
      await context.setLocale(locale);
    }
    emit(locale);
  }

  Future<void> toggleLanguage(BuildContext context) async {
    final nextLocale = state.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');
    await changeLanguage(context, nextLocale);
  }
}
