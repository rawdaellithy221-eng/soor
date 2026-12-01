import 'package:bloc/bloc.dart';

part 'more_state.dart';

class MoreCubit extends Cubit<MoreState> {
  MoreCubit() : super(const MoreState());

  void updateAccountField(String field, String value) {
    emit(
      MoreState(
        profileName: field == 'name' ? value : state.profileName,
        profilePhone: field == 'phone' ? value : state.profilePhone,
        name: field == 'name' ? value : state.name,
        phone: field == 'phone' ? value : state.phone,
        email: field == 'email' ? value : state.email,
        password: field == 'password' ? value : state.password,
        confirmPassword: field == 'confirmPassword'
            ? value
            : state.confirmPassword,
      ),
    );
  }
}
