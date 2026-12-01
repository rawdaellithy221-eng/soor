part of 'add_details_cubit.dart';

class AddDetailsState {
  const AddDetailsState({
    this.startDateTime,
    this.workerCount = 3,
    this.durationHours = 3,
    this.serviceType = 'سباك',
    this.language = 'عربي',
    this.hasCoordinator = true,
    this.notes = '',
  });

  final DateTime? startDateTime;
  final int workerCount;
  final int durationHours;
  final String serviceType;
  final String language;
  final bool hasCoordinator;
  final String notes;
}
