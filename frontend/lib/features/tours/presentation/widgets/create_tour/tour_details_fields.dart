import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/app_size.dart';
import 'package:frontend/core/utils/image_picker_util.dart';
import 'package:frontend/features/tours/presentation/bloc/create_tour_bloc/create_tour_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'tour_form_field.dart';

// Groups related inputs while the parent sheet owns form submission and bloc lifetime.
class TourDetailsFields extends StatefulWidget {
  const TourDetailsFields({super.key});

  @override
  State<TourDetailsFields> createState() => _TourDetailsFieldsState();
}

class _TourDetailsFieldsState extends State<TourDetailsFields> {
  final TextEditingController imageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final existingImage = context.read<CreateTourBloc>().state.imageCover;
    imageController.text = existingImage.isNotEmpty ? existingImage : '';
  }

  @override
  void dispose() {
    imageController.dispose();
    super.dispose();
  }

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
            sheetContext.read<CreateTourBloc>().add(
              CreateTourEvent.tourNameChanged(value.trim()),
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
            sheetContext.read<CreateTourBloc>().add(
              CreateTourEvent.priceChanged(double.tryParse(value) ?? 0),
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
            sheetContext.read<CreateTourBloc>().add(
              CreateTourEvent.difficultyChanged(value.trim().toLowerCase()),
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
            sheetContext.read<CreateTourBloc>().add(
              CreateTourEvent.summaryChanged(value.trim()),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        BlocListener<CreateTourBloc, CreateTourState>(
          listenWhen: (previous, current) =>
              previous.imageCover != current.imageCover,
          listener: (context, state) {
            final newValue = state.imageCover.isNotEmpty
                ? state.imageCover
                : '';
            if (newValue != imageController.text) {
              // Show the filename while the bloc keeps the full path for upload.
              imageController.text = newValue.split('/').last;
            }
          },
          child: SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TourFormField(
                    controller: imageController,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    autocorrect: false,
                    textInputAction: TextInputAction.next,
                    label: 'Cover image *',
                    hint: 'Click the camera icon to upload an image',

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a cover image';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      sheetContext.read<CreateTourBloc>().add(
                        CreateTourEvent.coverImageChanged(value.trim()),
                      );
                    },
                  ),
                ),
                SizedBox(width: AppSize.sizeDouble16),
                IconButton(
                  icon: const Icon(Icons.camera_alt_rounded),
                  onPressed: () async {
                    final image = await ImagePickerUtil.pickImage(
                      ImageSource.camera,
                    );

                    if (sheetContext.mounted && image != null) {
                      sheetContext.read<CreateTourBloc>().add(
                        CreateTourEvent.coverImageChanged(image.path),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble24),
      ],
    );
  }
}
