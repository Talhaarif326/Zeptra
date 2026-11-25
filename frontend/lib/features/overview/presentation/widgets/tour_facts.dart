import 'package:flutter/material.dart';
import 'package:frontend/core/appsize.dart';

class TourFacts extends StatelessWidget {
  const TourFacts({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: AppSize.sizeDouble8,
      runSpacing: AppSize.sizeDouble4,
      children: [
        Chip(label: Text('7 days')),
        Chip(label: Text('Up to 15 people')),
        Chip(label: Text('Medium difficulty')),
      ],
    );
  }
}
