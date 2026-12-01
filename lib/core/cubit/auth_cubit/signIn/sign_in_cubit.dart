import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(const SignInInitial());

  void signIn({
    required String phone,
    required String password,
  }) {
    emit(const SignInSuccess());
  }

  void reset() => emit(const SignInInitial());
}