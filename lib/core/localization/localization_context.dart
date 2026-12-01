import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

extension LocalizationContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  String bookingStatus(String status) => switch (status) {
    'قبول الحجز' => l10n.bookingAccepted,
    'وصول الحارس' => l10n.guardArrived,
    'منتهي' => l10n.bookingFinished,
    _ => status,
  };

  String bookingTime(String time) =>
      time.startsWith('اليوم') ? l10n.todayBookingTime : time;

  String localizedError(String message) => switch (message) {
    'رمز التحقق غير صحيح' => l10n.otpInvalid,
    'رقم الجوال مطلوب' => l10n.phoneRequired,
    'رقم الجوال غير صحيح' => l10n.phoneInvalid,
    'البريد الإلكتروني مطلوب' => l10n.emailRequired,
    'البريد الإلكتروني غير صحيح' => l10n.emailInvalid,
    'الاسم مطلوب' => l10n.nameRequired,
    'كلمة المرور مطلوبة' => l10n.passwordRequired,
    'كلمة المرور قصيرة' => l10n.passwordShort,
    'تأكيد كلمة المرور مطلوب' => l10n.confirmPasswordRequired,
    'كلمة المرور غير متطابقة' => l10n.passwordMismatch,
    'No address found' => l10n.addressNotFound,
    _ => message,
  };
}
