import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/constants/app_constants.dart';
import 'package:frontend/core/theme/app_size.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

import 'package:frontend/features/tours/presentation/bloc/tours_bloc/tours_bloc.dart';
import 'package:frontend/features/tours/presentation/widgets/create_tour_bottom_sheet.dart';
import 'package:frontend/features/tours/presentation/widgets/search_widget.dart';
import 'package:frontend/features/tours/presentation/widgets/sort_by.dart';

import 'package:frontend/features/tours/presentation/screens/tour_details_screen.dart';

// Display the API catalog and pass the selected tour to its details screen.
class HomeScreen extends StatefulWidget {
  const HomeScreen({this.isAuthenticated, super.key});
  final bool? isAuthenticated;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // This provider owns the tours bloc and closes it when the page is disposed.
    return BlocProvider(
      create: (context) => getIt<ToursBloc>(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Home'),
          actions: [SearchWidget.searchWidget(context)],
        ),
        // Rebuild the tour content from state emitted by ToursBloc.
        body: BlocBuilder<ToursBloc, ToursState>(
          builder: (context, state) {
            if (state.status.isLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state.tours.isNotEmpty ||
                widget.isAuthenticated == true) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppPadding.padding16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Sort by:'),
                        SizedBox(width: 8),
                        SortBy.sortBy(context),
                      ],
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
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
                      itemCount: state.tours.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          // Pass the already-loaded tour directly; the detail page makes no extra request.
                          onTap: () {
                            print(
                              'Tour ImageCover🔥${state.tours[index].imageCover}',
                            );
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    TourDetailsScreen(tour: state.tours[index]),
                              ),
                            );
                          },
                          child: Card(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Image.network(
                                  '${AppConstant.baseUrl.replaceAll('api/v1', 'img/tours/')}${state.tours[index].imageCover}',
                                  height: AppSize.tourGalleryHeight,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const SizedBox(
                                        height: AppSize.tourGalleryHeight,
                                        child: Center(
                                          child: Text('Image unavailable'),
                                        ),
                                      ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(
                                    AppPadding.padding12,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        state.tours[index].name,
                                        style: textTheme.titleMedium,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(
                                        height: AppSize.sizeDouble8,
                                      ),
                                      Text(
                                        state.tours[index].summary,
                                        style: textTheme.bodySmall,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(
                                        height: AppSize.sizeDouble12,
                                      ),
                                      Text(
                                        // A newly created tour may not include rating metadata.
                                        '★ ${state.tours[index].ratingsAverage?.toStringAsFixed(1) ?? '—'}',
                                        style: textTheme.titleMedium,
                                      ),
                                      Text(
                                        '${state.tours[index].ratingsQuantity ?? 0} reviews',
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
                    ),
                  ),
                ],
              );
            } else {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.error?.replaceAll('.', '.\n') ??
                          'Please log in to view tours',
                    ),
                    SizedBox(height: AppSize.sizeDouble16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<ToursBloc>().add(ToursEvent.getAllTours());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
          },
        ),
        floatingActionButton: BlocBuilder<SplashBloc, SplashState>(
          bloc: getIt<SplashBloc>(),
          builder: (context, state) {
            return getIt<SplashBloc>().state.isAuthenticated
                ? FloatingActionButton(
                    onPressed: () async {
                      final tourCreated = await CreateTourBottomSheet.show(
                        context,
                      );
                      if (tourCreated == true && context.mounted) {
                        context.read<ToursBloc>().add(
                          const ToursEvent.getAllTours(),
                        );
                      }
                    },
                    child: const Icon(Icons.add),
                  )
                : SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
