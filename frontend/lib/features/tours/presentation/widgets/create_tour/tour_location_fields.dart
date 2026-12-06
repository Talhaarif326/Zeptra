import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/features/tours/presentation/bloc/create_new_tour_bloc/create_new_tour_bloc.dart';
import 'tour_form_field.dart';

// Groups related inputs while the parent sheet owns form submission and bloc lifetime.
class TourLocationFields extends StatelessWidget {
  const TourLocationFields({super.key});

  @override
  Widget build(BuildContext sheetContext) {
    final theme = Theme.of(sheetContext);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Tour location (optional)', style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSize.sizeDouble12),
        TourFormField(
          label: 'Location latitude',

          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) return null;
            final parsed = double.tryParse(value.trim());
            if (parsed == null || !parsed.isFinite || parsed.abs() > 90) {
              return 'Enter a valid latitude';
            }
            return null;
          },
          onChanged: (value) => sheetContext.read<CreateNewTourBloc>().add(
            CreateNewTourEvent.locationLatitudeChanged(
              double.tryParse(value.trim()),
            ),
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble12),
        TourFormField(
          label: 'Location longitude',

          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) return null;
            final parsed = double.tryParse(value.trim());
            if (parsed == null || !parsed.isFinite || parsed.abs() > 180) {
              return 'Enter a valid longitude';
            }
            return null;
          },
          onChanged: (value) => sheetContext.read<CreateNewTourBloc>().add(
            CreateNewTourEvent.locationLongitudeChanged(
              double.tryParse(value.trim()),
            ),
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble12),
        TourFormField(
          label: 'Location description',

          onChanged: (value) => sheetContext.read<CreateNewTourBloc>().add(
            CreateNewTourEvent.locationDescriptionChanged(value.trim()),
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble12),
        TourFormField(
          label: 'Location day',

          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) return null;
            final parsed = int.tryParse(value.trim());
            if (parsed == null || parsed < 1) return 'Enter a valid day';
            return null;
          },
          onChanged: (value) => sheetContext.read<CreateNewTourBloc>().add(
            CreateNewTourEvent.locationDayChanged(int.tryParse(value.trim())),
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble24),
      ],
    );
  }
}
