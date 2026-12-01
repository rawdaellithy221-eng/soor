part of 'otp_verification_cubit.dart';

sealed class OtpVerificationState {
  const OtpVerificationState({
    required this.remainingSeconds,
    required this.otp,
  });

  final int remainingSeconds;
  final String otp;
}

class OtpVerificationInitial extends OtpVerificationState {
  const OtpVerificationInitial()
      : super(remainingSeconds: 60, otp: '');
}

class OtpVerificationCountdown extends OtpVerificationState {
  const OtpVerificationCountdown({
    required super.remainingSeconds,
    required super.otp,
  });
}

class OtpVerificationVerifying extends OtpVerificationState {
  const OtpVerificationVerifying({
    required super.remainingSeconds,
    required super.otp,
  });
}

class OtpVerificationSuccess extends OtpVerificationState {
  const OtpVerificationSuccess({
    required super.remainingSeconds,
    required super.otp,
  });
}

class OtpVerificationFailure extends OtpVerificationState {
  const OtpVerificationFailure({
    required super.remainingSeconds,
    required super.otp,
    required this.message,
  });

  final String message;
}

class OtpVerificationResending extends OtpVerificationState {
  const OtpVerificationResending({
    required super.remainingSeconds,
    required super.otp,
  });
}