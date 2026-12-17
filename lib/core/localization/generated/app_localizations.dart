import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'سور'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @services.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات'**
  String get services;

  /// No description provided for @bookings.
  ///
  /// In ar, this message translates to:
  /// **'الحجوزات'**
  String get bookings;

  /// No description provided for @more.
  ///
  /// In ar, this message translates to:
  /// **'المزيد'**
  String get more;

  /// No description provided for @account.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get account;

  /// No description provided for @chats.
  ///
  /// In ar, this message translates to:
  /// **'المحادثات'**
  String get chats;

  /// No description provided for @notifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notifications;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get yesterday;

  /// No description provided for @requestAcceptedNotification.
  ///
  /// In ar, this message translates to:
  /// **'تم قبول الطلب بنجاح'**
  String get requestAcceptedNotification;

  /// No description provided for @guardOnTheWay.
  ///
  /// In ar, this message translates to:
  /// **'الحارس في طريقه إليك'**
  String get guardOnTheWay;

  /// No description provided for @policy.
  ///
  /// In ar, this message translates to:
  /// **'الشروط و الاحكام'**
  String get policy;

  /// No description provided for @changeLanguage.
  ///
  /// In ar, this message translates to:
  /// **'تغيير اللغة'**
  String get changeLanguage;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل خروج'**
  String get logout;

  /// No description provided for @english.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @phoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get phoneNumber;

  /// No description provided for @email.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get email;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم كامل'**
  String get fullName;

  /// No description provided for @password.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPassword;

  /// No description provided for @edit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get edit;

  /// No description provided for @profileName.
  ///
  /// In ar, this message translates to:
  /// **'كريم خليل السيد'**
  String get profileName;

  /// No description provided for @profilePhone.
  ///
  /// In ar, this message translates to:
  /// **'+96654545656'**
  String get profilePhone;

  /// No description provided for @accountName.
  ///
  /// In ar, this message translates to:
  /// **'احمد على'**
  String get accountName;

  /// No description provided for @accountPhone.
  ///
  /// In ar, this message translates to:
  /// **'+966 000 000 00'**
  String get accountPhone;

  /// No description provided for @accountEmail.
  ///
  /// In ar, this message translates to:
  /// **'info@gmail.com'**
  String get accountEmail;

  /// No description provided for @serviceExcellent.
  ///
  /// In ar, this message translates to:
  /// **'خدمة ممتازة'**
  String get serviceExcellent;

  /// No description provided for @ratingAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تقييم'**
  String get ratingAdd;

  /// No description provided for @chatTimestampOne.
  ///
  /// In ar, this message translates to:
  /// **'12:17'**
  String get chatTimestampOne;

  /// No description provided for @chatTimestampTwo.
  ///
  /// In ar, this message translates to:
  /// **'12:47'**
  String get chatTimestampTwo;

  /// No description provided for @chatTimestampThree.
  ///
  /// In ar, this message translates to:
  /// **'13:47'**
  String get chatTimestampThree;

  /// No description provided for @termsIntroductionTitle.
  ///
  /// In ar, this message translates to:
  /// **'1. مقدمة'**
  String get termsIntroductionTitle;

  /// No description provided for @termsIntroduction.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في تطبيق \"سور Soor\". باستخدامك للتطبيق فإنك توافق على هذه الشروط والأحكام، لذا يرجى قراءتها بعناية قبل استخدام الخدمات.'**
  String get termsIntroduction;

  /// No description provided for @termsDefinitionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'2. تعريفات'**
  String get termsDefinitionsTitle;

  /// No description provided for @termsDefinitions.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق: تطبيق \"سور Soor\" وما يقدمه من خدمات إلكترونية.\nالمستخدم: كل شخص يقوم بإنشاء حساب أو استخدام التطبيق.\nالخدمات: خدمات الحجز والعمالة والمساندة المتاحة من خلال التطبيق.\nالحساب: الملف الشخصي الذي ينشئه المستخدم للاستفادة من خدمات التطبيق.'**
  String get termsDefinitions;

  /// No description provided for @termsUsageTitle.
  ///
  /// In ar, this message translates to:
  /// **'3. استخدام التطبيق'**
  String get termsUsageTitle;

  /// No description provided for @termsUsage.
  ///
  /// In ar, this message translates to:
  /// **'يلتزم المستخدم بتقديم معلومات صحيحة ومحدثة عند التسجيل أو طلب الخدمات.\nيجب المحافظة على سرية بيانات الدخول وعدم مشاركتها مع الآخرين.\nيُستخدم التطبيق للأغراض المشروعة فقط، ولا يجوز إساءة استخدامه أو تعطيل خدماته.\nيحق لإدارة التطبيق تعليق الحساب عند مخالفة هذه الشروط أو استخدام التطبيق بطريقة غير نظامية.'**
  String get termsUsage;

  /// No description provided for @termsServicesTitle.
  ///
  /// In ar, this message translates to:
  /// **'4. الخدمات'**
  String get termsServicesTitle;

  /// No description provided for @termsServices.
  ///
  /// In ar, this message translates to:
  /// **'يتيح التطبيق للمستخدم استعراض الخدمات المتاحة وتحديد تفاصيل الحجز والوقت المناسب.\nتخضع مواعيد تقديم الخدمة لتوفر العاملين وتأكيد الحجز من خلال التطبيق.\nقد تختلف تفاصيل الخدمة بحسب الموقع والطلب المحدد، ويتم عرض الرسوم قبل تأكيد الحجز.\nيلتزم المستخدم بالتواجد في الموقع والوقت المحددين وتقديم المعلومات اللازمة لإتمام الخدمة.'**
  String get termsServices;

  /// No description provided for @termsPaymentTitle.
  ///
  /// In ar, this message translates to:
  /// **'5. الرسوم والدفع'**
  String get termsPaymentTitle;

  /// No description provided for @termsPayment.
  ///
  /// In ar, this message translates to:
  /// **'تظهر قيمة الخدمة والرسوم الإضافية للمستخدم قبل إتمام عملية الحجز.\nيتم سداد المبالغ باستخدام طرق الدفع المتاحة في التطبيق.'**
  String get termsPayment;

  /// No description provided for @termsPrivacyTitle.
  ///
  /// In ar, this message translates to:
  /// **'6. الخصوصية'**
  String get termsPrivacyTitle;

  /// No description provided for @termsPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'نحافظ على بيانات المستخدم ونعالجها وفق سياسة الخصوصية المعتمدة، ولا نطلب إلا المعلومات اللازمة لتقديم الخدمة.'**
  String get termsPrivacy;

  /// No description provided for @termsUpdatesTitle.
  ///
  /// In ar, this message translates to:
  /// **'7. التعديلات والتواصل'**
  String get termsUpdatesTitle;

  /// No description provided for @termsUpdates.
  ///
  /// In ar, this message translates to:
  /// **'قد يتم تحديث هذه الشروط من وقت لآخر، ويعد استمرار استخدام التطبيق موافقة على التحديثات.\nللاستفسارات أو الملاحظات يمكن التواصل مع فريق الدعم من خلال قنوات التواصل المتاحة في التطبيق.'**
  String get termsUpdates;

  /// No description provided for @serviceRequestPerson.
  ///
  /// In ar, this message translates to:
  /// **'طلب فرد'**
  String get serviceRequestPerson;

  /// No description provided for @serviceEvents.
  ///
  /// In ar, this message translates to:
  /// **'مناسبات'**
  String get serviceEvents;

  /// No description provided for @serviceDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف الخدمة هنا'**
  String get serviceDescription;

  /// No description provided for @startNow.
  ///
  /// In ar, this message translates to:
  /// **'ابدء الآن'**
  String get startNow;

  /// No description provided for @bookNow.
  ///
  /// In ar, this message translates to:
  /// **'احجز الآن'**
  String get bookNow;

  /// No description provided for @discountFirstBooking.
  ///
  /// In ar, this message translates to:
  /// **' % خصم 50 \n على اول حجز'**
  String get discountFirstBooking;

  /// No description provided for @currentBooking.
  ///
  /// In ar, this message translates to:
  /// **'الحجز الحالى'**
  String get currentBooking;

  /// No description provided for @customerReviews.
  ///
  /// In ar, this message translates to:
  /// **'اراء عملائنا'**
  String get customerReviews;

  /// No description provided for @riyadh.
  ///
  /// In ar, this message translates to:
  /// **'الرياض, المملكة العربية السعوديه'**
  String get riyadh;

  /// No description provided for @locationEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get locationEdit;

  /// No description provided for @locationSearch.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن موقع'**
  String get locationSearch;

  /// No description provided for @moveMapPin.
  ///
  /// In ar, this message translates to:
  /// **'حرك المؤشر لاختيار المكان'**
  String get moveMapPin;

  /// No description provided for @locationCoordinates.
  ///
  /// In ar, this message translates to:
  /// **'احداثيات العوان على الخريطة'**
  String get locationCoordinates;

  /// No description provided for @selectLocation.
  ///
  /// In ar, this message translates to:
  /// **'Select your location'**
  String get selectLocation;

  /// No description provided for @loading.
  ///
  /// In ar, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @unknownLocation.
  ///
  /// In ar, this message translates to:
  /// **'موقع غير معروف'**
  String get unknownLocation;

  /// No description provided for @addressNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على عنوان'**
  String get addressNotFound;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// No description provided for @confirmLocation.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الموقع'**
  String get confirmLocation;

  /// No description provided for @additionalLocationData.
  ///
  /// In ar, this message translates to:
  /// **'بيانات إضافية للموقع'**
  String get additionalLocationData;

  /// No description provided for @areaName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المنطقة'**
  String get areaName;

  /// No description provided for @houseNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم المنزل'**
  String get houseNumber;

  /// No description provided for @floorNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الدور'**
  String get floorNumber;

  /// No description provided for @addressDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل اضافية للعنوان '**
  String get addressDetails;

  /// No description provided for @reviewDetails.
  ///
  /// In ar, this message translates to:
  /// **'مراجعه التفاصيل'**
  String get reviewDetails;

  /// No description provided for @payment.
  ///
  /// In ar, this message translates to:
  /// **'الدفع'**
  String get payment;

  /// No description provided for @paymentMethods.
  ///
  /// In ar, this message translates to:
  /// **'طرق الدفع'**
  String get paymentMethods;

  /// No description provided for @visa.
  ///
  /// In ar, this message translates to:
  /// **'فيزا'**
  String get visa;

  /// No description provided for @applePay.
  ///
  /// In ar, this message translates to:
  /// **'آبل باي'**
  String get applePay;

  /// No description provided for @mada.
  ///
  /// In ar, this message translates to:
  /// **'مدي'**
  String get mada;

  /// No description provided for @madaArabic.
  ///
  /// In ar, this message translates to:
  /// **'مدى'**
  String get madaArabic;

  /// No description provided for @paymentSummary.
  ///
  /// In ar, this message translates to:
  /// **'ملخص الدفع'**
  String get paymentSummary;

  /// No description provided for @orderValue.
  ///
  /// In ar, this message translates to:
  /// **'قيمة الطلب'**
  String get orderValue;

  /// No description provided for @serviceFee.
  ///
  /// In ar, this message translates to:
  /// **'رسوم الخدمة'**
  String get serviceFee;

  /// No description provided for @total.
  ///
  /// In ar, this message translates to:
  /// **'الاجمالي'**
  String get total;

  /// No description provided for @bookingDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الحجز'**
  String get bookingDetails;

  /// No description provided for @bookingNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الحجز'**
  String get bookingNumber;

  /// No description provided for @bookingStartTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت و تاريخ بدء الحجز'**
  String get bookingStartTime;

  /// No description provided for @guardCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد الحراس'**
  String get guardCount;

  /// No description provided for @showMore.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In ar, this message translates to:
  /// **'عرض أقل'**
  String get showLess;

  /// No description provided for @guardsCountValue.
  ///
  /// In ar, this message translates to:
  /// **'{count} أفراد'**
  String guardsCountValue(Object count);

  /// No description provided for @currencyRiyal.
  ///
  /// In ar, this message translates to:
  /// **'ريال'**
  String get currencyRiyal;

  /// No description provided for @priceRiyal.
  ///
  /// In ar, this message translates to:
  /// **'{amount} ريال'**
  String priceRiyal(Object amount);

  /// No description provided for @todayBookingTime.
  ///
  /// In ar, this message translates to:
  /// **'اليوم من 8:00 ص إلى 11:00 ص'**
  String get todayBookingTime;

  /// No description provided for @bookingAccepted.
  ///
  /// In ar, this message translates to:
  /// **'قبول الحجز'**
  String get bookingAccepted;

  /// No description provided for @guardArrived.
  ///
  /// In ar, this message translates to:
  /// **'وصول الحارس'**
  String get guardArrived;

  /// No description provided for @bookingFinished.
  ///
  /// In ar, this message translates to:
  /// **'منتهي'**
  String get bookingFinished;

  /// No description provided for @homeBookingFinished.
  ///
  /// In ar, this message translates to:
  /// **'منتهى'**
  String get homeBookingFinished;

  /// No description provided for @orderComplete.
  ///
  /// In ar, this message translates to:
  /// **'تم الانتهاء'**
  String get orderComplete;

  /// No description provided for @guardAccepted.
  ///
  /// In ar, this message translates to:
  /// **'قبول الحارس'**
  String get guardAccepted;

  /// No description provided for @orderTracking.
  ///
  /// In ar, this message translates to:
  /// **'متابعة الطلب'**
  String get orderTracking;

  /// No description provided for @trackingDescription.
  ///
  /// In ar, this message translates to:
  /// **'هنا يكتب الوصف'**
  String get trackingDescription;

  /// No description provided for @additionalTime.
  ///
  /// In ar, this message translates to:
  /// **'مد وقت إضافي'**
  String get additionalTime;

  /// No description provided for @additionalTimeService.
  ///
  /// In ar, this message translates to:
  /// **'وقت إضافي للخدمة ( {hours} ساعات )'**
  String additionalTimeService(Object hours);

  /// No description provided for @hoursCount.
  ///
  /// In ar, this message translates to:
  /// **'{hours} ساعات'**
  String hoursCount(Object hours);

  /// No description provided for @rating.
  ///
  /// In ar, this message translates to:
  /// **'تقييم'**
  String get rating;

  /// No description provided for @rated.
  ///
  /// In ar, this message translates to:
  /// **'تم التقييم'**
  String get rated;

  /// No description provided for @addDetails.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get addDetails;

  /// No description provided for @durationAndQuantity.
  ///
  /// In ar, this message translates to:
  /// **'العدد و المدة'**
  String get durationAndQuantity;

  /// No description provided for @requestedWorkers.
  ///
  /// In ar, this message translates to:
  /// **'عدد العمال المطلوبين'**
  String get requestedWorkers;

  /// No description provided for @serviceDurationHours.
  ///
  /// In ar, this message translates to:
  /// **'مدة الخدمة بالساعة'**
  String get serviceDurationHours;

  /// No description provided for @minimumThreeHours.
  ///
  /// In ar, this message translates to:
  /// **'( 3 ساعات كحد أدنى )'**
  String get minimumThreeHours;

  /// No description provided for @additionalDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل إضافية'**
  String get additionalDetails;

  /// No description provided for @serviceType.
  ///
  /// In ar, this message translates to:
  /// **'نوع المسكن'**
  String get serviceType;

  /// No description provided for @plumber.
  ///
  /// In ar, this message translates to:
  /// **'سباك'**
  String get plumber;

  /// No description provided for @fullSet.
  ///
  /// In ar, this message translates to:
  /// **'فول سوست'**
  String get fullSet;

  /// No description provided for @alcohol.
  ///
  /// In ar, this message translates to:
  /// **'كحول'**
  String get alcohol;

  /// No description provided for @requiredLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة المطلوبة'**
  String get requiredLanguage;

  /// No description provided for @arabicLanguage.
  ///
  /// In ar, this message translates to:
  /// **'عربي'**
  String get arabicLanguage;

  /// No description provided for @languageEnglishOption.
  ///
  /// In ar, this message translates to:
  /// **'english'**
  String get languageEnglishOption;

  /// No description provided for @coordinatorQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل يوجد منسق من طرفك'**
  String get coordinatorQuestion;

  /// No description provided for @yes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In ar, this message translates to:
  /// **'لا'**
  String get no;

  /// No description provided for @bookingDateHint.
  ///
  /// In ar, this message translates to:
  /// **'ادخل تاريخ الحجز'**
  String get bookingDateHint;

  /// No description provided for @additionalNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات إضافية هنا...'**
  String get additionalNotesHint;

  /// No description provided for @bookOrderPrice.
  ///
  /// In ar, this message translates to:
  /// **'( 1500 ريال ) طلب'**
  String get bookOrderPrice;

  /// No description provided for @reviewAppearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر العام'**
  String get reviewAppearance;

  /// No description provided for @reviewPunctuality.
  ///
  /// In ar, this message translates to:
  /// **'الالتزام بالوقت'**
  String get reviewPunctuality;

  /// No description provided for @reviewManners.
  ///
  /// In ar, this message translates to:
  /// **'أسلوب التعامل'**
  String get reviewManners;

  /// No description provided for @reviewTrust.
  ///
  /// In ar, this message translates to:
  /// **'الأمان والثقة'**
  String get reviewTrust;

  /// No description provided for @reviewSatisfaction.
  ///
  /// In ar, this message translates to:
  /// **'الرضا العام'**
  String get reviewSatisfaction;

  /// No description provided for @ratingTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get ratingTitle;

  /// No description provided for @send.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get send;

  /// No description provided for @ratingSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال تقييمك بنجاح'**
  String get ratingSuccess;

  /// No description provided for @close.
  ///
  /// In ar, this message translates to:
  /// **'اغلاق'**
  String get close;

  /// No description provided for @extendTimeSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'مد وقت اضافي'**
  String get extendTimeSheetTitle;

  /// No description provided for @bookingSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم بنجاح!'**
  String get bookingSuccess;

  /// No description provided for @accountCreatedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء حسابك بنجاح'**
  String get accountCreatedSuccess;

  /// No description provided for @bookingCreatedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حجز طلبك بنجاح'**
  String get bookingCreatedSuccess;

  /// No description provided for @goHome.
  ///
  /// In ar, this message translates to:
  /// **'الى الرئيسية'**
  String get goHome;

  /// No description provided for @followOrder.
  ///
  /// In ar, this message translates to:
  /// **'متابعه الطلب'**
  String get followOrder;

  /// No description provided for @discount.
  ///
  /// In ar, this message translates to:
  /// **'خصم'**
  String get discount;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'!مرحباً بك مرة أخرى'**
  String get welcomeBack;

  /// No description provided for @signInSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مع سور ... أنت في السليم ،  قم بتسجيل الدخول الآن'**
  String get signInSubtitle;

  /// No description provided for @forgotPasswordQuestion.
  ///
  /// In ar, this message translates to:
  /// **' هل نسيت كلمة المرور ؟'**
  String get forgotPasswordQuestion;

  /// No description provided for @forgotPasswordQuestionClean.
  ///
  /// In ar, this message translates to:
  /// **'هل نسيت كلمة المرور؟'**
  String get forgotPasswordQuestionClean;

  /// No description provided for @signIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول '**
  String get signIn;

  /// No description provided for @dontHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لا تمتلك حساب؟'**
  String get dontHaveAccount;

  /// No description provided for @newAccount.
  ///
  /// In ar, this message translates to:
  /// **'حساب جديد'**
  String get newAccount;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'! إنشاء حساب '**
  String get createAccount;

  /// No description provided for @emailAddress.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكترونى'**
  String get emailAddress;

  /// No description provided for @enterEmail.
  ///
  /// In ar, this message translates to:
  /// **'ادخل البريد الإلكترونى'**
  String get enterEmail;

  /// No description provided for @enterFullName.
  ///
  /// In ar, this message translates to:
  /// **'ادخل الاسم كامل'**
  String get enterFullName;

  /// No description provided for @pleaseEnterFullName.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال الاسم كامل'**
  String get pleaseEnterFullName;

  /// No description provided for @pleaseConfirmPassword.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء تأكيد كلمة المرور'**
  String get pleaseConfirmPassword;

  /// No description provided for @passwordsDoNotMatchPlural.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get passwordsDoNotMatchPlural;

  /// No description provided for @agreeTermsPrefix.
  ///
  /// In ar, this message translates to:
  /// **' أوافق على شروط الخدمةو'**
  String get agreeTermsPrefix;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @pleaseAcceptTerms.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء الموافقة على الشروط والأحكام'**
  String get pleaseAcceptTerms;

  /// No description provided for @registerAccount.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل حساب'**
  String get registerAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'هل تمتلك حساب بالفعل؟ '**
  String get alreadyHaveAccount;

  /// No description provided for @login.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل دخول'**
  String get login;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'هل نسيت كلمة المرور؟'**
  String get forgotPasswordTitle;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **' !إعادة ضبط كلمة المرور '**
  String get resetPasswordTitle;

  /// No description provided for @verify.
  ///
  /// In ar, this message translates to:
  /// **'التحقق'**
  String get verify;

  /// No description provided for @otpPrompt.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رمز التحقق الذي نرسله إليك: {phoneNumber}'**
  String otpPrompt(Object phoneNumber);

  /// No description provided for @didNotReceiveCode.
  ///
  /// In ar, this message translates to:
  /// **'لم تتلق الرمز؟ '**
  String get didNotReceiveCode;

  /// No description provided for @resend.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال'**
  String get resend;

  /// No description provided for @verifyAction.
  ///
  /// In ar, this message translates to:
  /// **'تحقق   '**
  String get verifyAction;

  /// No description provided for @phoneRequired.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال مطلوب'**
  String get phoneRequired;

  /// No description provided for @phoneInvalid.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال غير صحيح'**
  String get phoneInvalid;

  /// No description provided for @emailRequired.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني مطلوب'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني غير صحيح'**
  String get emailInvalid;

  /// No description provided for @nameRequired.
  ///
  /// In ar, this message translates to:
  /// **'الاسم مطلوب'**
  String get nameRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور مطلوبة'**
  String get passwordRequired;

  /// No description provided for @passwordShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور قصيرة'**
  String get passwordShort;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور مطلوب'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور غير متطابقة'**
  String get passwordMismatch;

  /// No description provided for @otpInvalid.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق غير صحيح'**
  String get otpInvalid;

  /// No description provided for @priceCurrencyBefore.
  ///
  /// In ar, this message translates to:
  /// **'ريال {amount} '**
  String priceCurrencyBefore(Object amount);

  /// No description provided for @customerNameOne.
  ///
  /// In ar, this message translates to:
  /// **'محمد احمد ابراهيم'**
  String get customerNameOne;

  /// No description provided for @customerNameTwo.
  ///
  /// In ar, this message translates to:
  /// **'سارة علي'**
  String get customerNameTwo;

  /// No description provided for @customerNameThree.
  ///
  /// In ar, this message translates to:
  /// **'خالد العتيبي'**
  String get customerNameThree;

  /// No description provided for @reviewTextOne.
  ///
  /// In ar, this message translates to:
  /// **'خدمة ممتازة وسرعة في التنفيذ، أنصح بالتعامل معهم.'**
  String get reviewTextOne;

  /// No description provided for @reviewTextTwo.
  ///
  /// In ar, this message translates to:
  /// **'تجربة جيدة بشكل عام، الموظفون ودودون.'**
  String get reviewTextTwo;

  /// No description provided for @reviewTextThree.
  ///
  /// In ar, this message translates to:
  /// **'أسعار مناسبة وجودة عمل جيدة.'**
  String get reviewTextThree;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
