// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:soor/core/cubit/language/language_cubit.dart';

void main() {
  test('language choice is persisted and restored', () async {
    SharedPreferences.setMockInitialValues({});
    final cubit = LanguageCubit();

    expect(cubit.state.locale.languageCode, 'ar');
    await cubit.setLanguage('en');
    expect(cubit.state.locale.languageCode, 'en');
    await cubit.close();

    final restoredCubit = LanguageCubit();
    await restoredCubit.loadLanguage();
    expect(restoredCubit.state.locale.languageCode, 'en');
    await restoredCubit.close();
  });
}
