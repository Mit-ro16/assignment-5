// lib/blocs/trip_details/trip_details_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'trip_details_event.dart';
import 'trip_details_state.dart';

class TripDetailsBloc extends Bloc<TripDetailsEvent, TripDetailsState> {
  TripDetailsBloc() : super(const TripDetailsState()) {
    on<PickupLocationChanged>(
      (e, emit) => emit(state.copyWith(pickupLocation: e.location)),
    );
    on<DropoffLocationChanged>(
      (e, emit) => emit(state.copyWith(dropoffLocation: e.location)),
    );
    on<RentalStartSelected>(
      (e, emit) => emit(state.copyWith(pickupDateTime: e.dateTime)),
    );
    on<RentalEndSelected>(
      (e, emit) => emit(state.copyWith(dropoffDateTime: e.dateTime)),
    );
    on<ToggleInsurance>(
      (e, emit) => emit(state.copyWith(insurance: e.enabled)),
    );
    on<ToggleGPS>((e, emit) => emit(state.copyWith(gps: e.enabled)));
    on<ConfirmTripEvent>((e, emit) {
      emit(state.copyWith(confirmed: true));
    });
  }
}
