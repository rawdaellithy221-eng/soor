part of 'booking_cubit.dart';

class BookingState {
  const BookingState({
    this.isAdditionalTime = false,
    this.additionalTimeHours = 0,
    this.isRated = false,
    this.ratings = const [],
  });

  final bool isAdditionalTime;
  final int additionalTimeHours;
  final bool isRated;
  final List<int> ratings;
}
