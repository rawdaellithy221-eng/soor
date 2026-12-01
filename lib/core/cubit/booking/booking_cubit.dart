import 'package:bloc/bloc.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  BookingCubit({this.bookingKey = 'default'})
    : super(_savedStates[bookingKey] ?? const BookingState());

  final String bookingKey;
  static final Map<String, BookingState> _savedStates = {};

  void setAdditionalTime(int hours) {
    _emitAndSave(
      BookingState(
        isAdditionalTime: true,
        additionalTimeHours: hours,
        isRated: state.isRated,
        ratings: state.ratings,
      ),
    );
  }

  void submitRatings(List<int> ratings) {
    _emitAndSave(
      BookingState(
        isAdditionalTime: state.isAdditionalTime,
        additionalTimeHours: state.additionalTimeHours,
        isRated: true,
        ratings: List<int>.unmodifiable(ratings),
      ),
    );
  }

  void _emitAndSave(BookingState newState) {
    _savedStates[bookingKey] = newState;
    emit(newState);
  }
}
