import 'package:equatable/equatable.dart';

abstract class RateTripEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SelectStarEvent extends RateTripEvent {
  final int stars;
  SelectStarEvent(this.stars);
  @override
  List<Object?> get props => [stars];
}

class ReviewChangedEvent extends RateTripEvent {
  final String review;
  ReviewChangedEvent(this.review);
  @override
  List<Object?> get props => [review];
}

class SubmitReviewEvent extends RateTripEvent {}
