import 'package:flutter_bloc/flutter_bloc.dart';
import 'trip_event.dart';
import 'trip_state.dart';
import 'package:car_rental_app/model/trip_model.dart';

class TripBloc extends Bloc<TripEvent, TripState> {
  TripBloc() : super(TripLoadingState()) {
    on<LoadTripsEvent>(_onLoadTrips);
  }

  void _onLoadTrips(LoadTripsEvent event, Emitter<TripState> emit) async {
    emit(TripLoadingState());
    await Future.delayed(const Duration(seconds: 1));

    try {
      final trips = [
        Trip(
          title: "Goa Getaway",
          dateRange: "12 Jan - 15 Jan",
          location: "Goa, India",
          imageUrl: "assets/images/goa.jpg",
          status: "Completed",
          isUpcoming: false,
        ),
        Trip(
          title: "Manali Adventure",
          dateRange: "25 Feb - 1 Mar",
          location: "Manali, India",
          imageUrl: "assets/images/manali.jpg",
          status: "Upcoming",
          isUpcoming: true,
        ),
      ];
      emit(TripLoadedState(trips));
    } catch (e) {
      emit(TripErrorState("Failed to load trips"));
    }
  }
}
