import 'package:frontend/core/network/dio_client.dart';
import 'package:frontend/core/storage/token_storage_sevice.dart';
import 'package:frontend/features/auth/data/datasource/auth_api_services.dart';
import 'package:frontend/features/auth/data/repository/auth_repository_impl.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/presentation/forgot_password/bloc/forgot_password_bloc.dart';
import 'package:frontend/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:frontend/features/auth/presentation/reset_password/bloc/reset_password_bloc.dart';
import 'package:frontend/features/auth/presentation/signup/bloc/signup_bloc.dart';
import 'package:frontend/features/profile/data/datasource/profile_api_services.dart';
import 'package:frontend/features/profile/data/repository/profile_repository_ipml.dart';
import 'package:frontend/features/profile/domain/repository/profile_repository.dart';
import 'package:frontend/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:frontend/features/splash/data/datasource/get_me_api_services.dart';
import 'package:frontend/features/splash/data/repository/get_me_repository_impl.dart';
import 'package:frontend/features/splash/domain/repository/get_me_repository.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_services.dart';
import 'package:frontend/features/tours/data/repository/tour_repositoryimpl.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';
import 'package:frontend/features/tours/presentation/bloc/booking_bloc/booking_bloc.dart';
import 'package:frontend/features/tours/presentation/bloc/create_new_tour_bloc/create_new_tour_bloc.dart';
import 'package:frontend/features/tours/presentation/bloc/tours_bloc/tours_bloc.dart';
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
  getIt.registerLazySingleton<AuthApiServices>(
    () => AuthApiServices(getIt<DioClient>().dio),
  );
  getIt.registerLazySingleton<ProfileApiServices>(
    () => ProfileApiServices(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<GetMeApiServices>(
    () => GetMeApiServices(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<GetMeRepository>(
    () => GetMeRepositoryImpl(
      apiServices: getIt<GetMeApiServices>(),
      profileApiServices: getIt<ProfileApiServices>(),
    ),
  );

  getIt.registerLazySingleton<TokenStorageService>(() => TokenStorageService());

  getIt.registerLazySingleton<TourRepository>(
    () => TourRepositoryImpl(getIt<TourApiService>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      apiServices: getIt<AuthApiServices>(),
      tokenStorageService: getIt<TokenStorageService>(),
    ),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      profileApiServices: getIt<ProfileApiServices>(),
      tokenStorageService: getIt<TokenStorageService>(),
    ),
  );

  getIt.registerFactory<LoginBloc>(
    () => LoginBloc(authRepository: getIt<AuthRepository>()),
  );
  getIt.registerFactory<ToursBloc>(
    () =>
        ToursBloc(tourRepository: getIt<TourRepository>())
          ..add(const ToursEvent.getAllTours()),
  );
  getIt.registerFactory<SignupBloc>(
    () => SignupBloc(signupRepository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<SplashBloc>(
    () => SplashBloc(
      tokenStorageService: getIt<TokenStorageService>(),
      getMeRepository: getIt<GetMeRepository>(),
    ),
  );

  getIt.registerFactory<CreateNewTourBloc>(
    () => CreateNewTourBloc(tourRepository: getIt<TourRepository>()),
  );
  getIt.registerFactory<ProfileBloc>(
    () => ProfileBloc(profileRepository: getIt<ProfileRepository>()),
  );
  getIt.registerFactory<ForgotPasswordBloc>(
    () => ForgotPasswordBloc(authRepository: getIt<AuthRepository>()),
  );
  getIt.registerFactory<ResetPasswordBloc>(
    () => ResetPasswordBloc(authRepository: getIt<AuthRepository>()),
  );
  // Each tour details page receives an independent checkout state instance.
  getIt.registerFactory<BookingBloc>(
    () => BookingBloc(tourRepository: getIt<TourRepository>()),
  );
}
