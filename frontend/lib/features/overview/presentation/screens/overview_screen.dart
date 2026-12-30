import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/features/overview/presentation/bloc/overview_bloc.dart';
import 'package:frontend/features/profile/presentation/screens/profile_screen.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:frontend/features/tours/presentation/screens/home_screen.dart';
import 'package:frontend/features/tours/presentation/screens/my_bookings_screen.dart';

// Main navigation shell for Home, Bookings, and Profile.
class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  @override
  Widget build(BuildContext context) {
    // Keep tab selection local to this overview route.
    return BlocProvider(
      create: (context) => OverviewBloc(),
      child: BlocBuilder<OverviewBloc, OverviewState>(
        builder: (context, overview) {
          return BlocBuilder<SplashBloc, SplashState>(
            bloc: getIt<SplashBloc>(),
            buildWhen: (previous, current) =>
                previous.isLoading != current.isLoading ||
                previous.isAuthenticated != current.isAuthenticated,
            builder: (context, state) {
              return Scaffold(
                body: switch (overview.selectedIndex) {
                  0 => HomeScreen(isAuthenticated: state.isAuthenticated),
                  1 => MyBookingsScreen(isAuthenticated: state.isAuthenticated),
                  _ => ProfileScreen(isAuthenticated: state.isAuthenticated),
                },
                bottomNavigationBar: DecoratedBox(
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: AppColors.border),
                    ),
                  ),
                  child: BottomNavigationBar(
                    backgroundColor: AppColors.surface,
                    selectedItemColor: AppColors.primary,
                    unselectedItemColor: AppColors.textSecondary,
                    selectedFontSize: 12,
                    unselectedFontSize: 12,
                    type: BottomNavigationBarType.fixed,
                    elevation: 0,
                    currentIndex: overview.selectedIndex,
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.home_outlined),
                        activeIcon: Icon(Icons.home_rounded),
                        label: 'Home',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.confirmation_number_outlined),
                        activeIcon: Icon(Icons.confirmation_number),
                        label: 'Bookings',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.person_outline_rounded),
                        activeIcon: Icon(Icons.person_rounded),
                        label: 'Profile',
                      ),
                    ],
                    // Dispatch tab changes through the overview bloc.
                    onTap: (value) {
                      context.read<OverviewBloc>().add(
                        OverviewEvent.onBottomNavigationBarTap(value),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
