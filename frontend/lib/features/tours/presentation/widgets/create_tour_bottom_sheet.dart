import 'package:flutter/material.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/features/tours/presentation/bloc/create_new_tour_bloc/create_new_tour_bloc.dart';

// Preview the tour creation fields using the sample payload below.
class CreateTourBottomSheet {
  static void show(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSize.sizeDouble24),
        ),
      ),
      builder: (sheetContext) {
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
                    Text('Tour details', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSize.sizeDouble12),
                    // Each field owns its input; sample values are hints only.
                    TextFormField(
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'Tour name *',
                        hintText: 'Karachi Coast Explorer',
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.trim().toLowerCase().isEmpty) {
                          return 'Please enter a tour name';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        getIt<CreateNewTourBloc>().add(
                          CreateNewTourEvent.tourNameChanged(value),
                        );
                      },
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'Price *',
                        hintText: '150',
                        suffixText: 'USD',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a price';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        getIt<CreateNewTourBloc>().add(
                          CreateNewTourEvent.priceChanged(
                            double.tryParse(value) ?? 0,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'Difficulty *',
                        hintText: 'easy',
                        helperText: 'easy, medium, or difficult',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a difficulty level';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        getIt<CreateNewTourBloc>().add(
                          CreateNewTourEvent.difficultyChanged(value),
                        );
                      },
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      textCapitalization: TextCapitalization.sentences,
                      minLines: 2,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: 'Summary *',
                        hintText: 'Explore the coast.',
                        alignLabelWithHint: true,
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.trim().toLowerCase().isEmpty) {
                          return 'Please enter a summary';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        getIt<CreateNewTourBloc>().add(
                          CreateNewTourEvent.summaryChanged(value),
                        );
                      },
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      autocorrect: false,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'Cover image *',
                        hintText: 'coast.jpg',
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.trim().toLowerCase().isEmpty) {
                          return 'Please enter a cover image';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        getIt<CreateNewTourBloc>().add(
                          CreateNewTourEvent.coverImageChanged(value),
                        );
                      },
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: 'Duration',
                              hintText: '7',
                              suffixText: 'days',
                            ),
                            onChanged: (value) {
                              getIt<CreateNewTourBloc>().add(
                                CreateNewTourEvent.durationChanged(
                                  int.tryParse(value) ?? 0,
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: 'Max group size',
                              hintText: '12',
                            ),
                            onChanged: (value) {
                              getIt<CreateNewTourBloc>().add(
                                CreateNewTourEvent.maxGroupSizeChanged(
                                  int.tryParse(value) ?? 0,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSize.sizeDouble24),
                    TextFormField(
                      minLines: 3,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Description',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      minLines: 3,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Images',
                        hintText: 'One image filename per line',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(labelText: 'Average rating'),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(labelText: 'Rating count'),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      minLines: 3,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Start dates',
                        hintText: 'One date per line (YYYY-MM-DD)',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      minLines: 3,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Guides',
                        hintText: 'One guide ID per line',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      minLines: 3,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Locations',
                        hintText: 'Tour itinerary locations',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    Text('Start location', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSize.sizeDouble12),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Start location description',
                      ),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Start address'),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    // The sample uses a GeoJSON Point with longitude before latitude.
                    TextFormField(
                      initialValue: 'Point',
                      readOnly: true,
                      decoration: const InputDecoration(
                        labelText: 'Location type',
                      ),
                    ),
                    const SizedBox(height: AppSize.sizeDouble16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextFormField(
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                              signed: true,
                            ),
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: 'Longitude',
                              hintText: '67.0011',
                            ),
                          ),
                        ),
                        SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: TextFormField(
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                              signed: true,
                            ),
                            textInputAction: TextInputAction.done,
                            decoration: InputDecoration(
                              labelText: 'Latitude',
                              hintText: '24.8607',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSize.sizeDouble24),
                    FilledButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        getIt<CreateNewTourBloc>().add(
                          CreateNewTourEvent.onAddTour(),
                        );
                      },
                      child: const Text('Add tour'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// {
//   "name": "Karachi Coast Explorer",
//   "price": 150,
//   "difficulty": "easy",
//   "summary": "Explore the coast.",
//   "imageCover": "coast.jpg",
//   "duration": 7,
//   "maxGroupSize": 12,
//   "startLocation": {
//     "type": "Point",
//     "coordinates": [
//       67.0011,
//       24.8607
//     ]
//   }
// }
