import 'package:flutter/material.dart';
import 'package:frontend/core/constants/app_constants.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/theme/app_size.dart';
import 'package:frontend/features/tours/domain/entities/booking_entity.dart';

class BookingCard extends StatelessWidget {
  const BookingCard({required this.booking, super.key});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cover = booking.tourImageCover?.trim() ?? '';
    final name = booking.tourName?.trim() ?? '';
    final place = booking.address?.trim() ?? '';
    // Show when the user booked in local time. The response has no departure date.
    final createdAt = booking.createdAt.toLocal();
    final locale = MaterialLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.padding16),
        child: Row(
          children: [
            if (cover.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSize.sizeDouble14),
                child: Image.network(
                  Uri.parse(AppConstant.baseUrl)
                      .resolve('/img/tours/${Uri.encodeComponent(cover)}')
                      .toString(),
                  width: AppSize.sizeDouble80,
                  height: AppSize.sizeDouble80,
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
              const SizedBox(width: AppSize.sizeDouble14),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (name.isNotEmpty)
                    Text(name, style: theme.textTheme.titleMedium),
                  if (place.isNotEmpty) ...[
                    const SizedBox(height: AppSize.sizeDouble4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: AppSize.sizeDouble16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: AppSize.sizeDouble4),
                        Expanded(
                          child: Text(place, style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppSize.sizeDouble8),
                  Text(
                    'Booked on ${locale.formatShortDate(createdAt)} at ${TimeOfDay.fromDateTime(createdAt).format(context)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
