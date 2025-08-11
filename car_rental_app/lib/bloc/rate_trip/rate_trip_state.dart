import 'package:equatable/equatable.dart';

class RateTripState extends Equatable {
  final int selectedStars;
  final String review;
  final bool submitting;
  final bool submitted;

  const RateTripState({
    this.selectedStars = 0,
    this.review = '',
    this.submitting = false,
    this.submitted = false,
  });

  RateTripState copyWith({
    int? selectedStars,
    String? review,
    bool? submitting,
    bool? submitted,
  }) {
    return RateTripState(
      selectedStars: selectedStars ?? this.selectedStars,
      review: review ?? this.review,
      submitting: submitting ?? this.submitting,
      submitted: submitted ?? this.submitted,
    );
  }

  @override
  List<Object?> get props => [selectedStars, review, submitting, submitted];
}
