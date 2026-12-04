import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/features/tours/presentation/bloc/create_new_tour_bloc/create_new_tour_bloc.dart';
import 'tour_form_field.dart';

// Groups related inputs while the parent sheet owns form submission and bloc lifetime.
class TourDetailsFields extends StatelessWidget {
  const TourDetailsFields({super.key});

  @override
  Widget build(BuildContext sheetContext) {
    final theme = Theme.of(sheetContext);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Tour details', style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSize.sizeDouble12),
        // Each field owns its input; sample values are hints only.
        TourFormField(
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          label: 'Tour name *',
          hint: 'Karachi Coast Explorer',

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a tour name';
            }
            return null;
          },
          onChanged: (value) {
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.tourNameChanged(value.trim()),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        TourFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          label: 'Price *',
          hint: '150',
          suffixText: 'USD',

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a price';
            }
            final price = double.tryParse(value.trim());
            if (price == null || !price.isFinite) {
              return 'Please enter a valid price';
            }
            return null;
          },
          onChanged: (value) {
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.priceChanged(double.tryParse(value) ?? 0),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        TourFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          textInputAction: TextInputAction.next,
          label: 'Difficulty *',
          hint: 'easy',
          helperText: 'easy, medium, or difficult',

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a difficulty level';
            }
            if (![
              'easy',
              'medium',
              'difficult',
            ].contains(value.trim().toLowerCase())) {
              return 'Choose easy, medium, or difficult';
            }
            return null;
          },
          onChanged: (value) {
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.difficultyChanged(value.trim().toLowerCase()),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        TourFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          textCapitalization: TextCapitalization.sentences,
          minLines: 2,
          maxLines: 3,
          label: 'Summary *',
          hint: 'Explore the coast.',
          alignLabelWithHint: true,

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a summary';
            }
            return null;
          },
          onChanged: (value) {
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.summaryChanged(value.trim()),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        TourFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          autocorrect: false,
          textInputAction: TextInputAction.next,
          label: 'Cover image *',
          hint: 'coast.jpg',

          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a cover image';
            }
            return null;
          },
          onChanged: (value) {
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.coverImageChanged(value.trim()),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble24),
      ],
    );
  }
}
