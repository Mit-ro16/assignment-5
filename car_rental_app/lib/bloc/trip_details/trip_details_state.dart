// lib/blocs/trip_details/trip_details_state.dart
import 'package:equatable/equatable.dart';

class TripDetailsState extends Equatable {
  final String pickupLocation;
  final String dropoffLocation;
  final String pickupDateTime;
  final String dropoffDateTime;
  final bool insurance;
  final bool gps;
  final bool confirmed;

  const TripDetailsState({
    this.pickupLocation = '',
    this.dropoffLocation = '',
    this.pickupDateTime = '',
    this.dropoffDateTime = '',
    this.insurance = false,
    this.gps = false,
    this.confirmed = false,
  });

  TripDetailsState copyWith({
    String? pickupLocation,
    String? dropoffLocation,
    String? pickupDateTime,
    String? dropoffDateTime,
    bool? insurance,
    bool? gps,
    bool? confirmed,
  }) {
    return TripDetailsState(
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropoffLocation: dropoffLocation ?? this.dropoffLocation,
      pickupDateTime: pickupDateTime ?? this.pickupDateTime,
      dropoffDateTime: dropoffDateTime ?? this.dropoffDateTime,
      insurance: insurance ?? this.insurance,
      gps: gps ?? this.gps,
      confirmed: confirmed ?? this.confirmed,
    );
  }

  @override
  List<Object?> get props => [
    pickupLocation,
    dropoffLocation,
    pickupDateTime,
    dropoffDateTime,
    insurance,
    gps,
    confirmed,
  ];
}
