import 'package:go_router/go_router.dart';
import 'package:soor/features/auth/view/screens/register_screen.dart';
import 'package:soor/features/checkOut/view/screens/check_out_screen.dart';
import 'package:soor/features/location/view/screens/confirm_location_screen.dart';
import 'package:soor/features/services/view/screens/sevices_screen.dart';
import 'package:soor/features/bookings/view/screens/bookings_screen.dart';
import 'package:soor/features/bookings/data/booking.dart';
import 'package:soor/features/bookings/view/screens/booking_details_screen.dart';
import 'package:soor/core/cubit/more/more_cubit.dart';
import 'package:soor/features/more/view/screens/more_screen.dart';
import 'package:soor/features/more/view/screens/account_screen.dart';
import 'package:soor/features/more/view/screens/policy_screen.dart';
import 'package:soor/features/more/view/screens/all_chats_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/features/notification/view/screens/notification_screen.dart';

import '../../features/addDetails/view/screens/add_details_screen.dart';
import '../../features/auth/view/screens/forgetPassword_screen.dart';
import '../../features/auth/view/screens/forgetVerification_screen.dart';
import '../../features/auth/view/screens/otp_verification_screen.dart';
import '../../features/auth/view/screens/passwordChanged_screen.dart';
import '../../features/auth/view/screens/resetPassword_screen.dart';
import '../../features/auth/view/screens/sign_in_screen.dart';
import '../../features/auth/view/screens/success_screen.dart';
import '../../features/checkOut/view/screens/checkout_sucess.dart';
import '../../features/home/view/screens/home_screen.dart';
import '../../features/location/view/screens/choose_location_screen.dart';

class AppRouter {
  static const String signin = '/signin';
  static const String register = '/register';
  static const String verification = '/verification';
  static const String success = '/success';

  static const String forgotPassword = '/forgot-password';
  static const String forgotVerification = '/forgot-verification';
  static const String resetPassword = '/reset-password';
  static const String passwordChanged = '/Password_changed';

  static const String home = '/home';
  static const String services = '/services';
  static const String bookings = '/bookings';
  static const String bookingDetails = '/bookings/details';
  static const String more = '/more';
  static const String account = '/account';
  static const String policy = '/policy';
  static const String chats = '/chats';
  static const String notifications = '/notifications';
  static const String location = '/location';
  static const String confirmLocation = '/confirmlocation';
  static const String addDetails = '/addDetails';
  static const String checkOut = '/checkOut';
  static const String checkOutSuccess = '/checkOutSuccess';

  static final GoRouter router = GoRouter(
    initialLocation: signin,
    routes: [
      GoRoute(path: signin, builder: (context, state) => SignInScreen()),
      GoRoute(
        path: register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: verification,
        builder: (context, state) => const OtpVerificationScreen(),
      ),
      GoRoute(
        path: success,
        builder: (context, state) => const SuccessScreen(),
      ),
      GoRoute(
        path: forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: forgotVerification,
        builder: (context, state) => const forgotVerificationScreen(),
      ),
      GoRoute(
        path: resetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: passwordChanged,
        builder: (context, state) => const PasswordChangedScreen(),
      ),
      GoRoute(path: home, builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: services,
        builder: (context, state) => const ServicesScreen(),
      ),
      GoRoute(
        path: bookings,
        builder: (context, state) => const BookingsScreen(),
      ),
      GoRoute(
        path: bookingDetails,
        builder: (context, state) =>
            BookingDetailsScreen(booking: state.extra! as Booking),
      ),
      GoRoute(path: more, builder: (context, state) => const MoreScreen()),
      GoRoute(
        path: account,
        builder: (context, state) => BlocProvider.value(
          value: state.extra! as MoreCubit,
          child: const AccountScreen(),
        ),
      ),
      GoRoute(path: policy, builder: (context, state) => const PolicyScreen()),
      GoRoute(path: chats, builder: (context, state) => const AllChatsScreen()),
      GoRoute(
        path: notifications,
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        path: location,
        builder: (context, state) => const locationScreen(),
      ),
      GoRoute(
        path: confirmLocation,
        builder: (context, state) => const ConfirmLocationScreen(),
      ),
      GoRoute(
        path: addDetails,
        builder: (context, state) => const AddDetailsScreen(),
      ),
      GoRoute(path: checkOut, builder: (context, state) => const CheckOut()),
      GoRoute(
        path: checkOutSuccess,
        builder: (context, state) => const checkOutSuccessScreen(),
      ),
    ],
  );
}
