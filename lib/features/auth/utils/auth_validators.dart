import 'package:soor/core/localization/generated/app_localizations.dart';

class AuthValidators {
  AuthValidators._();

  static String? phone(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.phoneRequired;
    }
    if (value.length < 9) {
      return l10n.phoneInvalid;
    }
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.emailRequired;
    }
    if (!value.contains('@')) {
      return l10n.emailInvalid;
    }
    return null;
  }

  static String? name(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.nameRequired;
    }
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.passwordRequired;
    }
    if (value.length < 8) {
      return l10n.passwordShort;
    }
    return null;
  }

  static String? confirmPassword(
    String? value,
    String password,
    AppLocalizations l10n,
  ) {
    if (value == null || value.isEmpty) {
      return l10n.confirmPasswordRequired;
    }
    if (value != password) {
      return l10n.passwordMismatch;
    }
    return null;
  }
}
