import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/apistatus/api_status.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';

part 'create_new_tour_event.dart';
part 'create_new_tour_state.dart';
part 'create_new_tour_bloc.freezed.dart';

// Builds domain entities from form inputs and exposes repository results to the sheet.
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
        latitude: (event) {
          emit(state.copyWith(latitude: event.latitude));
        },
        longitude: (event) {
          emit(state.copyWith(longitude: event.longitude));
        },
        startLocationDescriptionChanged: (event) {
          emit(state.copyWith(startLocationDescription: event.description));
        },
        locationLatitudeChanged: (event) {
          emit(state.copyWith(locationLatitude: event.value));
        },
        locationLongitudeChanged: (event) {
          emit(state.copyWith(locationLongitude: event.value));
        },
        locationDescriptionChanged: (event) {
          emit(state.copyWith(locationDescription: event.value));
        },
        locationDayChanged: (event) {
          emit(state.copyWith(locationDay: event.value));
        },
        maxGroupSizeChanged: (event) {
          emit(state.copyWith(maxGroupSize: event.value));
        },
        imagesChanged: (event) {
          emit(state.copyWith(images: event.images));
        },
        onAddTour: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));
          // Build the optional stop at submission time, using GeoJSON coordinate order.
          final tour = TourEntity(
            name: state.name,
            maxGroupSize: state.maxGroupSize,
            images: state.images.isEmpty ? null : state.images,
            difficulty: state.difficulty,
            price: state.price,
            summary: state.summary,
            imageCover: state.imageCover,
            locations:
                state.locationLatitude == null ||
                    state.locationLongitude == null
                ? null
                : [
                    TourLocationEntity(
                      description: state.locationDescription,
                      type: 'Point',
                      coordinates: [
                        state.locationLongitude!,
                        state.locationLatitude!,
                      ],
                      day: state.locationDay,
                    ),
                  ],
            startLocation: StartLocationEntity(
              description: state.startLocationDescription,
              type: 'Point',
              coordinates: [state.longitude, state.latitude],
              address: '',
            ),
          );
          // Preserve the entered values while updating only the submission outcome.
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
