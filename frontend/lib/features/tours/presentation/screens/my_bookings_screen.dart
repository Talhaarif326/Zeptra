import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/api_status/api_status.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/theme/app_size.dart';
import 'package:frontend/features/tours/presentation/bloc/booking_bloc/booking_bloc.dart';
import 'package:frontend/features/tours/presentation/widgets/booking_card.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key, this.isAuthenticated});

  final bool? isAuthenticated;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      // Keep list requests separate from the checkout bloc on the tour details screen.
      body: BlocProvider(
        create: (context) =>
            getIt<BookingBloc>()..add(BookingEvent.getMyBookings()),
        child: BlocConsumer<BookingBloc, BookingState>(
          listenWhen: (previous, current) =>
              current.status == ApiStatus.success ||
              current.status == ApiStatus.failure,
          listener: (context, state) {
            if (state.status == ApiStatus.success) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
            if (state.status == ApiStatus.failure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          buildWhen: (previous, current) =>
              previous.bookings != current.bookings,
          builder: (context, state) {
            return SafeArea(
              child: isAuthenticated == true
                  ? ListView.builder(
                      padding: const EdgeInsets.all(AppPadding.padding20),
                      itemCount: state.bookings.length,
                      itemBuilder: (context, index) {
                        return BookingCard(booking: state.bookings[index]);
                      },
                    )
                  : Center(child: Text('Please log in to view your bookings.')),
            );
          },
        ),
      ),
    );
  }
}
