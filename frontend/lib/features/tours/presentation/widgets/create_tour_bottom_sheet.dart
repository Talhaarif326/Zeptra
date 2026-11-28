import 'package:flutter/material.dart';
import 'package:frontend/core/theme/appsize.dart';

// Preview the tour creation fields using the sample payload below.
class CreateTourBottomSheet {
  static void show(BuildContext context) {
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
                  const TextField(
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Tour name',
                      hintText: 'Karachi Coast Explorer',
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble16),
                  const TextField(
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Price',
                      hintText: '150',
                      suffixText: 'USD',
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble16),
                  const TextField(
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Difficulty',
                      hintText: 'easy',
                      helperText: 'easy, medium, or difficult',
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble16),
                  const TextField(
                    textCapitalization: TextCapitalization.sentences,
                    minLines: 2,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Summary',
                      hintText: 'Explore the coast.',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble16),
                  const TextField(
                    autocorrect: false,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Cover image',
                      hintText: 'coast.jpg',
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble16),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: 'Duration',
                            hintText: '7',
                            suffixText: 'days',
                          ),
                        ),
                      ),
                      SizedBox(width: AppSize.sizeDouble12),
                      Expanded(
                        child: TextField(
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: 'Max group size',
                            hintText: '12',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSize.sizeDouble24),
                  Text('Start location', style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSize.sizeDouble12),
                  // The sample uses a GeoJSON Point with longitude before latitude.
                  TextFormField(
                    initialValue: 'Point',
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: 'Location type',
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble16),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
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
                        child: TextField(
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
                    // Placeholder only; submission will be connected to the backend later.
                    onPressed: () {},
                    child: const Text('Add tour'),
                  ),
                ],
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
