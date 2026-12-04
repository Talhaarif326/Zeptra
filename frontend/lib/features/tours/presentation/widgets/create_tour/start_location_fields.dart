import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/features/tours/presentation/bloc/create_new_tour_bloc/create_new_tour_bloc.dart';

// Groups related inputs while the parent sheet owns form submission and bloc lifetime.
class StartLocationFields extends StatelessWidget {
  const StartLocationFields({super.key});

  @override
  Widget build(BuildContext sheetContext) {
    final theme = Theme.of(sheetContext);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Start location', style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSize.sizeDouble12),
        Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: (value) {
                  sheetContext.read<CreateNewTourBloc>().add(
                    CreateNewTourEvent.latitude(
                      double.tryParse(value.trim()) ?? 0,
                    ),
                  );
                },
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Latitude',
                  hintText: 'Enter latitude',
                ),
              ),
            ),
            const SizedBox(width: AppSize.sizeDouble12),
            Expanded(
              child: TextField(
                onChanged: (value) {
                  sheetContext.read<CreateNewTourBloc>().add(
                    CreateNewTourEvent.longitude(
                      double.tryParse(value.trim()) ?? 0,
                    ),
                  );
                },
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Longitude',
                  hintText: 'Enter longitude',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        TextField(
          textCapitalization: TextCapitalization.sentences,
          minLines: 2,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Start location description',
            hintText: 'Describe the starting location',
          ),
          onChanged: (value) {
            sheetContext.read<CreateNewTourBloc>().add(
              CreateNewTourEvent.startLocationDescriptionChanged(value.trim()),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble24),
      ],
    );
  }
}
