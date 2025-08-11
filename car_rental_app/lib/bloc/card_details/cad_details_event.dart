import 'package:equatable/equatable.dart';

abstract class CardDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ToggleFeatureEvent extends CardDetailEvent {
  final int index;
  ToggleFeatureEvent(this.index);
  @override
  List<Object?> get props => [index];
}
