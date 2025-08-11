// lib/blocs/trip_details/trip_details_event.dart
import 'package:equatable/equatable.dart';

abstract class TripDetailsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PickupLocationChanged extends TripDetailsEvent {
  final String location;
  PickupLocationChanged(this.location);
  @override
  List<Object?> get props => [location];
}

class DropoffLocationChanged extends TripDetailsEvent {
  final String location;
  DropoffLocationChanged(this.location);
  @override
  List<Object?> get props => [location];
}

class RentalStartSelected extends TripDetailsEvent {
  final String dateTime;
  RentalStartSelected(this.dateTime);
  @override
  List<Object?> get props => [dateTime];
}

class RentalEndSelected extends TripDetailsEvent {
  final String dateTime;
  RentalEndSelected(this.dateTime);
  @override
  List<Object?> get props => [dateTime];
}

class ToggleInsurance extends TripDetailsEvent {
  final bool enabled;
  ToggleInsurance(this.enabled);
  @override
  List<Object?> get props => [enabled];
}

class ToggleGPS extends TripDetailsEvent {
  final bool enabled;
  ToggleGPS(this.enabled);
  @override
  List<Object?> get props => [enabled];
}

class ConfirmTripEvent extends TripDetailsEvent {}
