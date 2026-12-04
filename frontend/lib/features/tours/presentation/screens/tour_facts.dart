import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

// Present details from the selected tour model using bundled images.
class TourFacts extends StatelessWidget {
  const TourFacts({super.key, required this.tour});
  final TourEntity tour;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tour Details')),
      body: SafeArea(
        child: Center(
          child: ListView(
            children: [
              Image.asset(
                'assets/img/tours/${tour.imageCover}',
                height: AppSize.tourCoverHeight,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Text('Image not found');
                },
              ),
              Padding(
                padding: const EdgeInsets.all(AppPadding.padding20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tour.name, style: textTheme.headlineLarge),
                    const SizedBox(height: AppSize.sizeDouble12),
                    // Keep price and rating side by side while allowing their text to wrap.
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Price', style: textTheme.bodySmall),
                              const SizedBox(height: AppSize.sizeDouble4),
                              Text(
                                '${tour.price.toStringAsFixed(2)} USD',
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '★ ${tour.ratingsAverage?.toStringAsFixed(1) ?? '—'}',
                                style: textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSize.sizeDouble4),
                              Text(
                                '${tour.ratingsQuantity ?? 0} reviews',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSize.sizeDouble20),
                    Text(tour.summary, style: textTheme.bodyMedium),
                    const Divider(
                      height: AppSize.sizeDouble40,
                      color: AppColors.border,
                    ),
                    Text('Tour Facts', style: textTheme.titleLarge),
                    const SizedBox(height: AppSize.sizeDouble16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text('Duration', style: textTheme.bodyMedium),
                        ),
                        const SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: Text(
                            // Optional facts may be absent on newly created tours.
                            tour.duration == null
                                ? 'Not specified'
                                : '${tour.duration} days',
                            style: textTheme.titleMedium,
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSize.sizeDouble12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            'Group size',
                            style: textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: Text(
                            tour.maxGroupSize == null
                                ? 'Not specified'
                                : 'Up to ${tour.maxGroupSize} people',
                            style: textTheme.titleMedium,
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSize.sizeDouble12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            'Difficulty',
                            style: textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: Text(
                            tour.difficulty,
                            style: textTheme.titleMedium,
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ],
                    ),
                    const Divider(
                      height: AppSize.sizeDouble40,
                      color: AppColors.border,
                    ),
                    Text('About the Tour', style: textTheme.titleLarge),
                    const SizedBox(height: AppSize.sizeDouble12),
                    Text(
                      tour.description ?? 'Not provided',
                      style: textTheme.bodyMedium,
                    ),
                    const Divider(
                      height: AppSize.sizeDouble40,
                      color: AppColors.border,
                    ),
                    Text('Starting Location', style: textTheme.titleLarge),
                    const SizedBox(height: AppSize.sizeDouble12),
                    Text(
                      tour.startLocation?.description ?? 'Not provided',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSize.sizeDouble4),
                    Text(
                      tour.startLocation?.address ?? '',
                      style: textTheme.bodyMedium,
                    ),
                    // Only show optional sections when the tour supplies their data.
                    if (tour.startDates?.isNotEmpty ?? false) ...[
                      const SizedBox(height: AppSize.sizeDouble24),
                      Text('Start Dates', style: textTheme.titleLarge),
                      const SizedBox(height: AppSize.sizeDouble12),
                      Wrap(
                        spacing: AppSize.sizeDouble24,
                        runSpacing: AppSize.sizeDouble12,
                        children: [
                          for (final date in tour.startDates!)
                            Text(
                              // Format dates using the locale supplied by MaterialApp.
                              MaterialLocalizations.of(
                                context,
                              ).formatMediumDate(date),
                              style: textTheme.bodyMedium,
                            ),
                        ],
                      ),
                    ],
                    // Render itinerary stops in the order provided by the tour data.
                    if (tour.locations?.isNotEmpty ?? false) ...[
                      const Divider(
                        height: AppSize.sizeDouble40,
                        color: AppColors.border,
                      ),
                      Text('Tour Stops', style: textTheme.titleLarge),
                      const SizedBox(height: AppSize.sizeDouble16),
                      for (final location in tour.locations!)
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppPadding.padding16,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  'Day ${location.day}',
                                  style: textTheme.titleMedium?.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSize.sizeDouble16),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  location.description,
                                  style: textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                    // Resolve gallery filenames against the same asset directory as tour covers.
                    if (tour.images?.isNotEmpty ?? false) ...[
                      const Divider(
                        height: AppSize.sizeDouble40,
                        color: AppColors.border,
                      ),
                      Text('Photos', style: textTheme.titleLarge),
                      const SizedBox(height: AppSize.sizeDouble16),
                      for (final image in tour.images!)
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppPadding.padding12,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppSize.sizeDouble12,
                            ),
                            child: Image.asset(
                              'assets/img/tours/$image',
                              height: AppSize.tourCoverHeight,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Text('Image not found');
                              },
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
