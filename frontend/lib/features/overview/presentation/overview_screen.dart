import 'package:flutter/material.dart';

import 'package:frontend/core/appsize.dart';
import 'package:frontend/core/models/tour_model.dart';
import 'package:frontend/core/route_manger.dart';
import 'package:frontend/utils/assets_loader.dart';
import 'package:frontend/widgets/tour_facts.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  late final Future<List<TourModel>> _tours = AssetsLoader.loadJson();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Overview'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(RouteManager.login);
            },
            icon: const Icon(Icons.account_circle),
          ),
        ],
      ),
      body: FutureBuilder<List<TourModel>>(
        future: _tours,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            final tours = snapshot.data!;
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
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => TourFacts(tour: tours[index]),
                      ),
                    );
                  },
                  child: Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Image.asset(
                          'assets/img/tours/${tours[index].imageCover}',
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
                                tours[index].name,
                                style: textTheme.titleMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: AppSize.sizeDouble8),
                              Text(
                                tours[index].summary,
                                style: textTheme.bodySmall,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: AppSize.sizeDouble12),
                              Text(
                                '★ ${tours[index].ratingsAverage.toStringAsFixed(1)}',
                                style: textTheme.titleMedium,
                              ),
                              Text(
                                '${tours[index].ratingsQuantity} reviews',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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
