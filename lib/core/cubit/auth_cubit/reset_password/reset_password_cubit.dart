import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(const ResetPasswordInitial());

  void resetPassword({required String password}) {
    emit(const ResetPasswordSuccess());
  }

  void reset() => emit(const ResetPasswordInitial());
}