import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/features/tours/presentation/bloc/create_new_tour_bloc/create_new_tour_bloc.dart';
import 'tour_form_field.dart';

// Groups related inputs while the parent sheet owns form submission and bloc lifetime.
class OptionalTourFields extends StatelessWidget {
  const OptionalTourFields({super.key});

  @override
  Widget build(BuildContext sheetContext) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TourFormField(
          keyboardType: TextInputType.number,
          label: 'Max group size (optional)',
          validator: (value) {
            if (value == null || value.trim().isEmpty) return null;
            final size = int.tryParse(value.trim());
            if (size == null || size < 2 || size > 100) {
              return 'Enter a group size between 2 and 100';
            }
            return null;
          },
          onChanged: (value) {
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.maxGroupSizeChanged(
                int.tryParse(value.trim()),
              ),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        TourFormField(
          label: 'Image (optional)',
          hint: 'Enter an image filename',
          onChanged: (value) {
            // Keep the single input compatible with the API image list.
            final image = value.trim();
            final images = image.isEmpty ? <String>[] : <String>[image];
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.imagesChanged(images),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble24),
      ],
    );
  }
}
