import 'package:equatable/equatable.dart';

class CardDetailState extends Equatable {
  final List<bool> features;
  const CardDetailState({this.features = const [false, false, false, false]});

  CardDetailState copyWith({List<bool>? features}) =>
      CardDetailState(features: features ?? this.features);

  @override
  List<Object?> get props => [features];
}
