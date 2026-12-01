import 'package:bloc/bloc.dart';

part 'add_details_state.dart';

class AddDetailsCubit extends Cubit<AddDetailsState> {
  AddDetailsCubit() : super(const AddDetailsState());

  void setStartDateTime(DateTime value) {
    emit(
      AddDetailsState(
        startDateTime: value,
        workerCount: state.workerCount,
        durationHours: state.durationHours,
        serviceType: state.serviceType,
        language: state.language,
        hasCoordinator: state.hasCoordinator,
        notes: state.notes,
      ),
    );
  }

  void changeWorkerCount(int value) {
    emit(
      AddDetailsState(
        startDateTime: state.startDateTime,
        workerCount: value.clamp(1, 99).toInt(),
        durationHours: state.durationHours,
        serviceType: state.serviceType,
        language: state.language,
        hasCoordinator: state.hasCoordinator,
        notes: state.notes,
      ),
    );
  }

  void changeDuration(int value) {
    emit(
      AddDetailsState(
        startDateTime: state.startDateTime,
        workerCount: state.workerCount,
        durationHours: value.clamp(1, 24).toInt(),
        serviceType: state.serviceType,
        language: state.language,
        hasCoordinator: state.hasCoordinator,
        notes: state.notes,
      ),
    );
  }

  void selectServiceType(String value) {
    emit(
      AddDetailsState(
        startDateTime: state.startDateTime,
        workerCount: state.workerCount,
        durationHours: state.durationHours,
        serviceType: value,
        language: state.language,
        hasCoordinator: state.hasCoordinator,
        notes: state.notes,
      ),
    );
  }

  void selectLanguage(String value) {
    emit(
      AddDetailsState(
        startDateTime: state.startDateTime,
        workerCount: state.workerCount,
        durationHours: state.durationHours,
        serviceType: state.serviceType,
        language: value,
        hasCoordinator: state.hasCoordinator,
        notes: state.notes,
      ),
    );
  }

  void setCoordinator(bool value) {
    emit(
      AddDetailsState(
        startDateTime: state.startDateTime,
        workerCount: state.workerCount,
        durationHours: state.durationHours,
        serviceType: state.serviceType,
        language: state.language,
        hasCoordinator: value,
        notes: state.notes,
      ),
    );
  }

  void setNotes(String value) {
    emit(
      AddDetailsState(
        startDateTime: state.startDateTime,
        workerCount: state.workerCount,
        durationHours: state.durationHours,
        serviceType: state.serviceType,
        language: state.language,
        hasCoordinator: state.hasCoordinator,
        notes: value,
      ),
    );
  }
}
