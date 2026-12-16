import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/tours/data/models/tour_model/tour_model.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

final getToursModel = TourModel(
  id: '1',
  name: 'Tour 1',
  difficulty: 'easy',
  price: 100,
  summary: 'A great tour',
  imageCover: 'image1.jpg',
);

final createTourModel = TourModel(
  id: '1',
  name: 'Tour 2',
  difficulty: 'easy',
  price: 100,
  summary: 'A great tour',
  imageCover: 'image1.jpg',
);

final getToursApiResponse = ApiResponse<List<TourModel>>(
  status: 'success',
  statusCode: 200,
  message: 'Tours fetched successfully',
  data: [getToursModel],
);

final createTourApiResponse = ApiResponse<TourModel>(
  status: 'success',
  statusCode: 201,
  message: 'Tour created successfully',
  data: createTourModel,
);

TourEntity createTourEntity({required String imageCover}) => TourEntity(
  name: 'Tour 2',
  difficulty: 'easy',
  price: 150,
  summary: 'A great tour',
  imageCover: imageCover,
);
