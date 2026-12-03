import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/apistatus/api_status.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';

part 'create_new_tour_event.dart';
part 'create_new_tour_state.dart';
part 'create_new_tour_bloc.freezed.dart';

class CreateNewTourBloc extends Bloc<CreateNewTourEvent, CreateNewTourState> {
  final TourRepository tourRepository;
  CreateNewTourBloc({required this.tourRepository})
    : super(CreateNewTourState()) {
    on<CreateNewTourEvent>((event, emit) async {
      await event.map(
        tourNameChanged: (event) {
          emit(state.copyWith(name: event.name));
        },
        priceChanged: (event) {
          emit(state.copyWith(price: event.price));
        },
        difficultyChanged: (event) {
          emit(state.copyWith(difficulty: event.difficulty));
        },
        summaryChanged: (event) {
          emit(state.copyWith(summary: event.summary));
        },
        coverImageChanged: (event) {
          emit(state.copyWith(imageCover: event.coverImage));
        },
        durationChanged: (event) {
          emit(state.copyWith(duration: event.duration));
        },
        maxGroupSizeChanged: (event) {
          emit(state.copyWith(maxGroupSize: event.maxGroupSize));
        },
        locationChanged: (event) {
          emit(state.copyWith(locations: [...state.locations, event.location]));
        },
        onAddTour: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));
          final tour = TourEntity(
            name: state.name,
            duration: state.duration,
            maxGroupSize: state.maxGroupSize,
            difficulty: state.difficulty,
            ratingsAverage: state.ratingsAverage,
            ratingsQuantity: state.ratingsQuantity,
            price: state.price,
            summary: state.summary,
            description: state.description,
            imageCover: state.imageCover,
            images: state.images,
            startDates: state.startDates,
            guides: state.guides,
            startLocation: state.startLocation,
            locations: state.locations,
          );
          print('this is tour Enitity : $tour');
          final response = await tourRepository.createTour(tour: tour);
          response.when(
            success: (value) {
              emit(
                state.copyWith(
                  status: ApiStatus.success,
                  successMessage: 'Tour created successfully',
                ),
              );
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
                  errorMessage: error.message,
                ),
              );
            },
          );
        },
      );
    });
  }
}
