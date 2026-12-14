import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/app_size.dart';
import 'package:frontend/core/utils/image_picker_util.dart';

import 'package:frontend/features/tours/presentation/bloc/create_tour_bloc/create_tour_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'tour_form_field.dart';

// Groups related inputs while the parent sheet owns form submission and bloc lifetime.
class OptionalTourFields extends StatefulWidget {
  const OptionalTourFields({super.key});

  @override
  State<OptionalTourFields> createState() => _OptionalTourFieldsState();
}

class _OptionalTourFieldsState extends State<OptionalTourFields> {
  final TextEditingController imageController = TextEditingController();

  @override
  void initState() {
    final exsitingImage = context.read<CreateTourBloc>().state.images;
    imageController.text = exsitingImage.isNotEmpty ? exsitingImage.first : '';
    super.initState();
  }

  @override
  void dispose() {
    imageController.dispose();
    super.dispose();
  }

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
            sheetContext.read<CreateTourBloc>().add(
              CreateTourEvent.maxGroupSizeChanged(int.tryParse(value.trim())),
            );
          },
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        BlocListener<CreateTourBloc, CreateTourState>(
          listenWhen: (previous, current) => previous.images != current.images,
          listener: (context, state) {
            final newValue = state.images.isNotEmpty ? state.images.first : '';
            if (imageController.text != newValue) {
              imageController.text = newValue;
            }
          },
          child: SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                Expanded(
                  child: TourFormField(
                    controller: imageController,
                    label: 'Image (optional)',
                    hint: 'Click the camera icon to upload an image',
                    onChanged: (value) {
                      // Keep the single input compatible with the API image list.
                      final image = value.trim();
                      final images = image.isEmpty
                          ? <String>[]
                          : <String>[image];
                      sheetContext.read<CreateTourBloc>().add(
                        CreateTourEvent.imagesChanged(images),
                      );
                    },
                  ),
                ),
                SizedBox(width: AppSize.sizeDouble16),
                IconButton(
                  icon: const Icon(Icons.camera_alt_rounded),
                  onPressed: () async {
                    final image = await ImagePickerUtil.pickImage(
                      ImageSource.gallery,
                    );

                    if (sheetContext.mounted && image != null) {
                      sheetContext.read<CreateTourBloc>().add(
                        // The picker returns one photo, but the upload accepts a list of paths.
                        CreateTourEvent.imagesChanged([image.path]),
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
