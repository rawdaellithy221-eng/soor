// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Soor';

  @override
  String get home => 'Home';

  @override
  String get services => 'Services';

  @override
  String get bookings => 'Bookings';

  @override
  String get more => 'More';

  @override
  String get account => 'Account';

  @override
  String get chats => 'Chats';

  @override
  String get notifications => 'Notifications';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get requestAcceptedNotification => 'Request Accepted Successfully';

  @override
  String get guardOnTheWay => 'The guard is on the way to you';

  @override
  String get policy => 'Terms and Conditions';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get logout => 'Log out';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get email => 'Email address';

  @override
  String get fullName => 'Full name';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get edit => 'Edit';

  @override
  String get profileName => 'Kareem Khalil Al-Sayed';

  @override
  String get profilePhone => '+96654545656';

  @override
  String get accountName => 'Ahmed Ali';

  @override
  String get accountPhone => '+966 000 000 00';

  @override
  String get accountEmail => 'info@gmail.com';

  @override
  String get serviceExcellent => 'Excellent service';

  @override
  String get ratingAdd => 'Add a review';

  @override
  String get chatTimestampOne => '12:17';

  @override
  String get chatTimestampTwo => '12:47';

  @override
  String get chatTimestampThree => '13:47';

  @override
  String get termsIntroductionTitle => '1. Introduction';

  @override
  String get termsIntroduction =>
      'Welcome to the \"Soor\" application. By using the app, you agree to these terms and conditions. Please read them carefully before using the services.';

  @override
  String get termsDefinitionsTitle => '2. Definitions';

  @override
  String get termsDefinitions =>
      'Application: The \"Soor\" application and the electronic services it provides.\nUser: Anyone who creates an account or uses the application.\nServices: Booking, staffing, and support services available through the application.\nAccount: The profile created by the user to access the application services.';

  @override
  String get termsUsageTitle => '3. Use of the Application';

  @override
  String get termsUsage =>
      'Users must provide accurate and up-to-date information when registering or requesting services.\nKeep your sign-in details confidential and do not share them with others.\nThe application may only be used for lawful purposes. Misuse or disruption of its services is not permitted.\nThe application administrators may suspend accounts that violate these terms or use the application unlawfully.';

  @override
  String get termsServicesTitle => '4. Services';

  @override
  String get termsServices =>
      'The application lets users browse available services and choose booking details and a suitable time.\nService appointments depend on staff availability and booking confirmation through the application.\nService details may vary by location and request. Fees are shown before a booking is confirmed.\nUsers must be present at the specified location and time and provide the information needed to complete the service.';

  @override
  String get termsPaymentTitle => '5. Fees and Payment';

  @override
  String get termsPayment =>
      'The service price and any additional fees are displayed before the booking is completed.\nPayments are made using the payment methods available in the application.';

  @override
  String get termsPrivacyTitle => '6. Privacy';

  @override
  String get termsPrivacy =>
      'We protect and process user data according to the applicable privacy policy and only request information needed to provide the service.';

  @override
  String get termsUpdatesTitle => '7. Updates and Contact';

  @override
  String get termsUpdates =>
      'These terms may be updated from time to time. Continued use of the application means you accept the updates.\nFor questions or feedback, contact the support team through the channels available in the application.';

  @override
  String get serviceRequestPerson => 'Individual booking';

  @override
  String get serviceEvents => 'Events';

  @override
  String get serviceDescription => 'Service description here';

  @override
  String get startNow => 'Start now';

  @override
  String get bookNow => 'Book now';

  @override
  String get discountFirstBooking => '50% off\nyour first booking';

  @override
  String get currentBooking => 'Current booking';

  @override
  String get customerReviews => 'Customer reviews';

  @override
  String get riyadh => 'Riyadh, Kingdom of Saudi Arabia';

  @override
  String get locationEdit => 'Edit';

  @override
  String get locationSearch => 'Search for a location';

  @override
  String get moveMapPin => 'Move the pin to choose a location';

  @override
  String get locationCoordinates => 'Location coordinates on the map';

  @override
  String get selectLocation => 'Select your location';

  @override
  String get loading => 'Loading...';

  @override
  String get unknownLocation => 'Unknown location';

  @override
  String get addressNotFound => 'No address found';

  @override
  String get save => 'Save';

  @override
  String get confirm => 'Confirm';

  @override
  String get confirmLocation => 'Confirm location';

  @override
  String get additionalLocationData => 'Additional location details';

  @override
  String get areaName => 'Area name';

  @override
  String get houseNumber => 'House number';

  @override
  String get floorNumber => 'Floor number';

  @override
  String get addressDetails => 'Additional address details ';

  @override
  String get reviewDetails => 'Review details';

  @override
  String get payment => 'Pay';

  @override
  String get paymentMethods => 'Payment methods';

  @override
  String get visa => 'Visa';

  @override
  String get applePay => 'Apple Pay';

  @override
  String get mada => 'Mada';

  @override
  String get madaArabic => 'Mada';

  @override
  String get paymentSummary => 'Payment summary';

  @override
  String get orderValue => 'Order amount';

  @override
  String get serviceFee => 'Service fee';

  @override
  String get total => 'Total';

  @override
  String get bookingDetails => 'Booking details';

  @override
  String get bookingNumber => 'Booking number';

  @override
  String get bookingStartTime => 'Booking start date and time';

  @override
  String get guardCount => 'Number of guards';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String guardsCountValue(Object count) {
    return '$count guards';
  }

  @override
  String get currencyRiyal => 'SAR';

  @override
  String priceRiyal(Object amount) {
    return '$amount SAR';
  }

  @override
  String get todayBookingTime => 'Today from 8:00 AM to 11:00 AM';

  @override
  String get bookingAccepted => 'Booking accepted';

  @override
  String get guardArrived => 'Guard arrived';

  @override
  String get bookingFinished => 'Completed';

  @override
  String get homeBookingFinished => 'Completed';

  @override
  String get orderComplete => 'Completed';

  @override
  String get guardAccepted => 'Guard accepted';

  @override
  String get orderTracking => 'Order tracking';

  @override
  String get trackingDescription => 'Description goes here';

  @override
  String get additionalTime => 'Additional time';

  @override
  String additionalTimeService(Object hours) {
    return 'Additional service time ($hours hours)';
  }

  @override
  String hoursCount(Object hours) {
    return '$hours hours';
  }

  @override
  String get rating => 'Rate';

  @override
  String get rated => 'Rated';

  @override
  String get addDetails => 'Details';

  @override
  String get durationAndQuantity => 'Quantity and duration';

  @override
  String get requestedWorkers => 'Number of workers requested';

  @override
  String get serviceDurationHours => 'Service duration in hours';

  @override
  String get minimumThreeHours => '(3 hours minimum)';

  @override
  String get additionalDetails => 'Additional details';

  @override
  String get serviceType => 'Service type';

  @override
  String get plumber => 'Plumber';

  @override
  String get fullSet => 'Full set';

  @override
  String get alcohol => 'Alcohol';

  @override
  String get requiredLanguage => 'Required language';

  @override
  String get arabicLanguage => 'Arabic';

  @override
  String get languageEnglishOption => 'English';

  @override
  String get coordinatorQuestion => 'Will you provide a coordinator?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get bookingDateHint => 'Enter booking date';

  @override
  String get additionalNotesHint => 'Additional notes here...';

  @override
  String get bookOrderPrice => '(SAR 1500) Book';

  @override
  String get reviewAppearance => 'Overall appearance';

  @override
  String get reviewPunctuality => 'Punctuality';

  @override
  String get reviewManners => 'Manner and conduct';

  @override
  String get reviewTrust => 'Safety and trust';

  @override
  String get reviewSatisfaction => 'Overall satisfaction';

  @override
  String get ratingTitle => 'Rating';

  @override
  String get send => 'Send';

  @override
  String get ratingSuccess => 'Your rating was submitted successfully';

  @override
  String get close => 'Close';

  @override
  String get extendTimeSheetTitle => 'Extend additional time';

  @override
  String get bookingSuccess => 'Success!';

  @override
  String get accountCreatedSuccess => 'Your account was created successfully';

  @override
  String get bookingCreatedSuccess => 'Your booking was successful';

  @override
  String get goHome => 'Go to home';

  @override
  String get followOrder => 'Track order';

  @override
  String get discount => 'Discount';

  @override
  String get welcomeBack => 'Welcome back!';

  @override
  String get signInSubtitle => 'With Soor, you\'re in safe hands. Sign in now.';

  @override
  String get forgotPasswordQuestion => 'Forgot your password?';

  @override
  String get forgotPasswordQuestionClean => 'Forgot your password?';

  @override
  String get signIn => 'Sign in ';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get newAccount => 'Create account';

  @override
  String get createAccount => 'Create an account';

  @override
  String get emailAddress => 'Email address';

  @override
  String get enterEmail => 'Enter your email';

  @override
  String get enterFullName => 'Enter your full name';

  @override
  String get pleaseEnterFullName => 'Please enter your full name';

  @override
  String get pleaseConfirmPassword => 'Please confirm your password';

  @override
  String get passwordsDoNotMatchPlural => 'The passwords do not match';

  @override
  String get agreeTermsPrefix => ' I agree to the terms of service';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get pleaseAcceptTerms => 'Please accept the terms and conditions';

  @override
  String get registerAccount => 'Create account';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get login => 'Sign in';

  @override
  String get forgotPasswordTitle => 'Forgot your password?';

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get verify => 'Verification';

  @override
  String otpPrompt(Object phoneNumber) {
    return 'Enter the verification code sent to you: $phoneNumber';
  }

  @override
  String get didNotReceiveCode => 'Didn\'t receive the code? ';

  @override
  String get resend => 'Resend';

  @override
  String get verifyAction => 'Verify   ';

  @override
  String get phoneRequired => 'Phone number is required';

  @override
  String get phoneInvalid => 'Invalid phone number';

  @override
  String get emailRequired => 'Email address is required';

  @override
  String get emailInvalid => 'Invalid email address';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordShort => 'Password is too short';

  @override
  String get confirmPasswordRequired => 'Password confirmation is required';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get otpInvalid => 'Invalid verification code';

  @override
  String priceCurrencyBefore(Object amount) {
    return 'SAR $amount ';
  }

  @override
  String get customerNameOne => 'Mohammed Ahmed Ibrahim';

  @override
  String get customerNameTwo => 'Sarah Ali';

  @override
  String get customerNameThree => 'Khalid Al-Otaibi';

  @override
  String get reviewTextOne =>
      'Excellent service and fast delivery. I recommend them.';

  @override
  String get reviewTextTwo =>
      'A good overall experience; the staff were friendly.';

  @override
  String get reviewTextThree => 'Reasonable prices and good quality work.';
}
