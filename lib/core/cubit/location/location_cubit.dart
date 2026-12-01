import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';
import 'package:meta/meta.dart';

part 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(const LocationInitial());

  Timer? _debounce;
  LatLng? selectedLocation;
  final Geocoding _geocoding = Geocoding();

  void selectLocation(LatLng location) {
    selectedLocation = location;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      emit(const LocationLoading());
      try {
        final placemarks = await _geocoding.placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );
        if (placemarks.isEmpty) {
          emit(const LocationError('No address found'));
          return;
        }
        final placemark = placemarks.first;
        final parts = <String>[
          if (placemark.street != null && placemark.street!.isNotEmpty) placemark.street!,
          if (placemark.subLocality != null && placemark.subLocality!.isNotEmpty) placemark.subLocality!,
          if (placemark.locality != null && placemark.locality!.isNotEmpty) placemark.locality!,
          if (placemark.country != null && placemark.country!.isNotEmpty) placemark.country!,
        ];
        final address = parts.isNotEmpty ? parts.join(', ') : 'Unknown location';
        emit(LocationLoaded(
          latitude: location.latitude,
          longitude: location.longitude,
          address: address,
        ));
      } catch (error) {
        emit(LocationError(error.toString()));
      }
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}