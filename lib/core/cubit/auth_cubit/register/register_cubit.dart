import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterInitial());

  void register({
    required String phone,
    required String email,
    required String name,
    required String password,
  }) {
    emit(const RegisterSuccess());
  }

  void reset() => emit(const RegisterInitial());
}