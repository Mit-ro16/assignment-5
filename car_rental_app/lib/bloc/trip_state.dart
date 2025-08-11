import 'package:equatable/equatable.dart';
import 'package:car_rental_app/model/trip_model.dart';

abstract class TripState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TripLoadingState extends TripState {}

class TripLoadedState extends TripState {
  final List<Trip> trips;

  TripLoadedState(this.trips);

  @override
  List<Object?> get props => [trips];
}

class TripErrorState extends TripState {
  final String message;

  TripErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
