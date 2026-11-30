import 'package:frontend/core/network/dio_client.dart';
import 'package:frontend/core/storage/token_storage_sevice.dart';
import 'package:frontend/features/auth/data/datasource/signup_api_services.dart';
import 'package:frontend/features/auth/data/repository/signup_repository_impl.dart';
import 'package:frontend/features/auth/domain/repository/signup_repository.dart';
import 'package:frontend/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:frontend/features/auth/presentation/signup/bloc/signup_bloc.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_services.dart';
import 'package:frontend/features/tours/data/repository/tour_repositoryimpl.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';
import 'package:frontend/features/tours/presentation/bloc/tours_bloc.dart';
import 'package:get_it/get_it.dart';

// Share dependencies between screens through one application-wide locator.
final getIt = GetIt.instance;

// Build dependencies from infrastructure toward the feature's presentation layer.
void setUpLocator() {
  // Dio -> Retrofit service -> repository -> BLoC.
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<TourApiService>(
    () => TourApiService(getIt<DioClient>().dio),
  );
  getIt.registerLazySingleton<SignupApiServices>(
    () => SignupApiServices(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<TokenStorageService>(() => TokenStorageService());

  getIt.registerFactory<TourRepository>(
    () => TourRepositoryImpl(getIt<TourApiService>()),
  );
  getIt.registerFactory<SignupRepository>(
    () => SignupRepositoryImpl(
      apiServices: getIt<SignupApiServices>(),
      tokenStorageService: getIt<TokenStorageService>(),
    ),
  );

  getIt.registerLazySingleton<LoginBloc>(() => LoginBloc());
  getIt.registerLazySingleton<ToursBloc>(
    () => ToursBloc(tourRepository: getIt<TourRepository>()),
  );
  getIt.registerLazySingleton<SignupBloc>(
    () => SignupBloc(signupRepository: getIt<SignupRepository>()),
  );

  getIt.registerLazySingleton<SplashBloc>(
    () => SplashBloc(tokenStorageService: getIt<TokenStorageService>()),
  );
}
