import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(const LanguageState(Locale('ar')));

  static const _languageKey = 'selected_language';

  Future<void> loadLanguage() async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString(_languageKey) ?? 'ar';
    if (languageCode == 'ar' || languageCode == 'en') {
      emit(LanguageState(Locale(languageCode)));
    }
  }

  Future<void> setLanguage(String languageCode) async {
    if (languageCode != 'ar' && languageCode != 'en') return;
    emit(LanguageState(Locale(languageCode)));
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languageKey, languageCode);
  }

  Future<void> toggleLanguage() =>
      setLanguage(state.locale.languageCode == 'ar' ? 'en' : 'ar');
}
