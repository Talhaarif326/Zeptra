import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/appsize.dart';
import 'package:frontend/core/models/tour_model.dart';
import 'package:frontend/features/login/presentation/bloc/login_bloc.dart';
import 'package:frontend/main.dart';

import 'package:frontend/utils/assets_loader.dart';
import 'package:frontend/widgets/creat_tour_bottom_sheet.dart';
import 'package:frontend/widgets/search_widget.dart';

import 'package:frontend/widgets/tour_facts.dart';

// Display the bundled tour catalog and open details for the selected tour.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Reuse the same loading future while this screen state remains mounted.
  late final Future<List<TourModel>> _tours = AssetsLoader.loadJson();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Home'),
        actions: [SearchWidget.searchWidget(context)],
      ),
      // Render loading, data, and failure states from the asset-loading future.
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
                // Allow extra card height as the system text scale increases.
                mainAxisExtent:
                    AppSize.tourGalleryHeight +
                    AppPadding.padding12 * 2 +
                    MediaQuery.textScalerOf(
                      context,
                    ).scale(AppSize.sizeDouble200),
              ),
              // The demo grid currently expects nine tours in the bundled sample data.
              itemCount: 9,
              itemBuilder: (context, index) {
                return GestureDetector(
                  // Pass the already-loaded tour directly; the detail page makes no extra request.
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
      floatingActionButton: BlocBuilder<LoginBloc, LoginState>(
        bloc: getIt<LoginBloc>(),
        builder: (context, state) {
          return getIt<LoginBloc>().state.isSuccessful
              ? FloatingActionButton(
                  onPressed: () {
                    CreateTourBottomSheet.show(context);
                  },
                  child: const Icon(Icons.add),
                )
              : SizedBox.shrink();
        },
      ),
    );
  }
}
