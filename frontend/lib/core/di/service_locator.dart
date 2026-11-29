import 'package:frontend/core/network/dio_client.dart';
import 'package:frontend/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:frontend/features/tours/data/datasources/api_services.dart';
import 'package:frontend/features/tours/data/repository/repositoryimpl.dart';
import 'package:frontend/features/tours/domain/repository/repository.dart';
import 'package:frontend/features/tours/presentation/bloc/tours_bloc.dart';
import 'package:get_it/get_it.dart';

// Share dependencies between screens through one application-wide locator.
final getIt = GetIt.instance;

// Build dependencies from infrastructure toward the feature's presentation layer.
void setUpLocator() {
  // Dio -> Retrofit service -> repository -> BLoC.
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<ApiServices>(
    () => ApiServices(getIt<DioClient>().dio),
  );

  getIt.registerFactory<TourRepository>(
    () => TourRepositoryImpl(getIt<ApiServices>()),
  );

  getIt.registerLazySingleton<LoginBloc>(() => LoginBloc());
  getIt.registerLazySingleton<ToursBloc>(
    () => ToursBloc(tourRepository: getIt<TourRepository>()),
  );
}
