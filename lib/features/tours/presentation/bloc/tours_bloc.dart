import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';
import 'package:frontend/features/tours/domain/repository/repository.dart';

part 'tours_event.dart';
part 'tours_state.dart';
part 'tours_bloc.freezed.dart';

// Convert repository results into state that the tours UI can render.
class ToursBloc extends Bloc<ToursEvent, ToursState> {
  final TourRepository tourRepository;
  ToursBloc({required this.tourRepository}) : super(const ToursState()) {
    on<ToursEvent>((event, emit) async {
      await event.map(
        getAllTours: (event) async {
          // The repository hides HTTP models and returns domain entities or a failure.
          emit(state.copyWith(isLoading: true));
          final response = await tourRepository.getTours();
          response.when(
            success: (tours) =>
                emit(state.copyWith(tours: tours, isLoading: false)),
            failure: (error) =>
                emit(state.copyWith(error: error.message, isLoading: false)),
          );
        },
      );
    });
  }
}
