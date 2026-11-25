import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:frontend/core/appsize.dart';
import 'package:frontend/core/models/tour_model.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  late final Future<TourModel> _tour = _loadTour();

  Future<TourModel> _loadTour() async {
    final jsonString = await rootBundle.loadString('assets/sample_data.json');
    final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
    return TourModel.fromJson(jsonMap);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Overview')),
      body: FutureBuilder<TourModel>(
        future: _tour,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            final tour = snapshot.data!;
            return GridView.builder(
              padding: const EdgeInsets.all(AppPadding.padding16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSize.sizeDouble12,
                mainAxisSpacing: AppSize.sizeDouble12,
                mainAxisExtent:
                    AppSize.tourGalleryHeight +
                    AppPadding.padding12 * 2 +
                    MediaQuery.textScalerOf(
                      context,
                    ).scale(AppSize.sizeDouble200),
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                return Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset(
                        'assets/img/tours/${tour.imageCover}',
                        height: AppSize.tourGalleryHeight,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox(
                              height: AppSize.tourGalleryHeight,
                              child: Center(child: Text('Image unavailable')),
                            ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppPadding.padding12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tour.name,
                              style: textTheme.titleMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSize.sizeDouble8),
                            Text(
                              tour.summary,
                              style: textTheme.bodySmall,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSize.sizeDouble12),
                            Text(
                              '★ ${tour.ratingsAverage.toStringAsFixed(1)}',
                              style: textTheme.titleMedium,
                            ),
                            Text(
                              '${tour.ratingsQuantity} reviews',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
          return const Text('No data available');
        },
      ),
    );
  }
}
