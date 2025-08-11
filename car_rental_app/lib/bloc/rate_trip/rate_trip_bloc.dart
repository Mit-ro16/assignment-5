import 'package:flutter_bloc/flutter_bloc.dart';
import 'rate_trip_event.dart';
import 'rate_trip_state.dart';

class RateTripBloc extends Bloc<RateTripEvent, RateTripState> {
  RateTripBloc() : super(const RateTripState()) {
    on<SelectStarEvent>(
      (e, emit) => emit(state.copyWith(selectedStars: e.stars)),
    );
    on<ReviewChangedEvent>((e, emit) => emit(state.copyWith(review: e.review)));
    on<SubmitReviewEvent>((e, emit) {
      emit(state.copyWith(submitting: true));
      // Simulate a network call
      Future.delayed(const Duration(seconds: 1), () {
        emit(state.copyWith(submitting: false, submitted: true));
      });
    });
  }
}
