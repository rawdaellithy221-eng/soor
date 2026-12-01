import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'otp_verification_state.dart';

class OtpVerificationCubit extends Cubit<OtpVerificationState> {
  static const initialSeconds = 60;

  Timer? _timer;
  int _remainingSeconds = initialSeconds;
  String _otp = '';

  OtpVerificationCubit() : super(const OtpVerificationInitial()) {
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _remainingSeconds = initialSeconds;
    emit(OtpVerificationCountdown(
      remainingSeconds: _remainingSeconds,
      otp: _otp,
    ));
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        _remainingSeconds = 0;
        emit(OtpVerificationCountdown(
          remainingSeconds: _remainingSeconds,
          otp: _otp,
        ));
      } else {
        _remainingSeconds--;
        emit(OtpVerificationCountdown(
          remainingSeconds: _remainingSeconds,
          otp: _otp,
        ));
      }
    });
  }

  void setOtp(String value) {
    _otp = value;
    emit(OtpVerificationCountdown(
      remainingSeconds: _remainingSeconds,
      otp: _otp,
    ));
  }

  void verify() {
    if (_otp.length < 6) {
      emit(OtpVerificationFailure(
        remainingSeconds: _remainingSeconds,
        otp: _otp,
        message: 'رمز التحقق غير صحيح',
      ));
      return;
    }
    emit(OtpVerificationSuccess(
      remainingSeconds: _remainingSeconds,
      otp: _otp,
    ));
  }

  void resend() {
    if (_remainingSeconds > 0) return;
    _otp = '';
    _startCountdown();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}