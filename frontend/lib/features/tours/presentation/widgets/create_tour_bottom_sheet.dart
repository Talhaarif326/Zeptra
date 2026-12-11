import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/features/tours/presentation/bloc/create_new_tour_bloc/create_new_tour_bloc.dart';
import 'package:frontend/features/tours/presentation/bloc/tours_bloc/tours_bloc.dart';

import 'create_tour/tour_details_fields.dart';
import 'create_tour/start_location_fields.dart';
import 'create_tour/tour_location_fields.dart';
import 'create_tour/optional_tour_fields.dart';

// Collect the fields required to create a tour.
class CreateTourBottomSheet {
  static Future<bool?> show(BuildContext context) async {
    final formKey = GlobalKey<FormState>();

    return await showModalBottomSheet<bool?>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        maxWidth: MediaQuery.sizeOf(context).width,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSize.sizeDouble24),
        ),
      ),
      // One bloc belongs to each sheet opening and is closed with the sheet.
      builder: (_) => BlocProvider(
        create: (_) => getIt<CreateNewTourBloc>(),
        child: BlocConsumer<CreateNewTourBloc, CreateNewTourState>(
          // Handle submission transitions once, rather than on every field edit.
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (sheetContext, state) {
            if (state.status.isSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.successMessage ?? 'Tour created successfully',
                  ),
                ),
              );
              Navigator.pop(sheetContext, true);
              getIt<ToursBloc>().add(const ToursEvent.getAllTours());
            } else if (state.status.isFailure) {
              ScaffoldMessenger.of(sheetContext).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage ?? 'Unable to create tour'),
                ),
              );
            }
          },
          builder: (sheetContext, state) {
            final theme = Theme.of(sheetContext);

            // Keep the form scrollable and above the keyboard on smaller screens.
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
              ),
              child: SafeArea(
                top: false,
                child: Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      AppPadding.padding20,
                      0,
                      AppPadding.padding20,
                      AppPadding.padding24,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Create a tour',
                                style: theme.textTheme.titleLarge,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Close',
                              onPressed: () => Navigator.pop(sheetContext),
                              icon: const Icon(Icons.close_rounded),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSize.sizeDouble16),
                        const TourDetailsFields(),
                        const StartLocationFields(),
                        const TourLocationFields(),
                        const OptionalTourFields(),
                        FilledButton(
                          onPressed: state.status.isLoading
                              ? null
                              : () {
                                  if (!formKey.currentState!.validate()) return;
                                  sheetContext.read<CreateNewTourBloc>().add(
                                    CreateNewTourEvent.onAddTour(),
                                  );
                                },
                          child: Text(
                            state.status.isLoading
                                ? 'Creating tour...'
                                : 'Add tour',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
