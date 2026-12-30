import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

// Show the launch artwork, then enter the overview after the demo delay.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<SplashBloc>()..add(SplashEvent.checkAuthStatus()),

      // Start the splash event as soon as the route creates its bloc.
      child: BlocListener<SplashBloc, SplashState>(
        listenWhen: (previous, current) =>
            previous.isLoading != current.isLoading,
        listener: (context, state) {
          if (state.isAuthenticated) {
            // Remove splash from the stack so Back cannot return to it.
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteManager.overview,
              (route) => false,
            );
          } else if (!state.isAuthenticated) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteManager.overview,
              (route) => false,
            );
          }
        },
        child: Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              const DecoratedBox(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/splash.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.05),
                      Colors.black.withValues(alpha: 0.42),
                    ],
                  ),
                ),
              ),
              Center(
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 900),
                  tween: Tween(begin: 0.0, end: 1.0),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 18 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: const Text(
                    'ZEPTRA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 8,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          blurRadius: 18,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
