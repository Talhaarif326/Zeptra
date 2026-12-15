import 'package:frontend/core/di/service_dependencies.dart';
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
  getIt.registerLazySingleton<AuthApiService>(
    () => AuthApiService(getIt<DioClient>().dio),
  );
  getIt.registerLazySingleton<ProfileApiService>(
    () => ProfileApiService(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<GetMeApiService>(
    () => GetMeApiService(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<GetMeRepository>(
    () => GetMeRepositoryImpl(
      apiService: getIt<GetMeApiService>(),
      profileApiService: getIt<ProfileApiService>(),
    ),
  );

  getIt.registerLazySingleton<TokenStorageService>(() => TokenStorageService());

  getIt.registerLazySingleton<TourRepository>(
    () => TourRepositoryImpl(getIt<TourApiService>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      apiService: getIt<AuthApiService>(),
      tokenStorageService: getIt<TokenStorageService>(),
    ),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      profileApiService: getIt<ProfileApiService>(),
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

  getIt.registerFactory<CreateTourBloc>(
    () => CreateTourBloc(tourRepository: getIt<TourRepository>()),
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
