import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/api_status/api_status.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';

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
          emit(state.copyWith(status: ApiStatus.loading));
          final response = await tourRepository.getTours(sort: event.sort);
          response.when(
            success: (tours) =>
                emit(state.copyWith(tours: tours, status: ApiStatus.success)),
            failure: (error) => emit(
              state.copyWith(error: error.message, status: ApiStatus.failure),
            ),
          );
        },
      );
    });
  }
}
