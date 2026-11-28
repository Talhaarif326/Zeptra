import 'package:frontend/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:get_it/get_it.dart';

// Share dependencies between screens through one application-wide locator.
final getIt = GetIt.instance;

// Create LoginBloc on first use and reuse its demo sign-in state across routes.
void setUpLocator() {
  getIt.registerLazySingleton(() => LoginBloc());
}
