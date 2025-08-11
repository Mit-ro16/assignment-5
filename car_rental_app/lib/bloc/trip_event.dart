import 'package:equatable/equatable.dart';

abstract class TripEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTripsEvent extends TripEvent {}
