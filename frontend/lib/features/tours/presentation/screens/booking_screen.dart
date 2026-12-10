import 'package:flutter/material.dart';

// Placeholder page; checkout currently runs from TourFacts.
class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book Tour')),
      body: Center(child: Text('Booking screen content')),
    );
  }
}
