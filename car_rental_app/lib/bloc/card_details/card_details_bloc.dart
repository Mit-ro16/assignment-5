import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:car_rental_app/bloc/card_details/card_detail_state.dart';
import 'package:car_rental_app/bloc/card_details/cad_details_event.dart';

class CardDetailBloc extends Bloc<CardDetailEvent, CardDetailState> {
  CardDetailBloc() : super(const CardDetailState()) {
    on<ToggleFeatureEvent>((e, emit) {
      final updated = List<bool>.from(state.features);
      if (e.index >= 0 && e.index < updated.length) {
        updated[e.index] = !updated[e.index];
      }
      emit(state.copyWith(features: updated));
    });
  }
}
