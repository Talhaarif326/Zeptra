import 'package:flutter/material.dart';

// Shared field decoration; callers retain their own validation and bloc callbacks.
class TourFormField extends StatelessWidget {
  const TourFormField({
    super.key,
    required this.label,
    this.hint,
    this.helperText,
    this.suffixText,
    this.controller,
    this.alignLabelWithHint = false,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autovalidateMode,
    this.autocorrect = true,
    this.minLines,
    this.maxLines = 1,
    this.validator,
    this.onChanged,
  });

  final String label;
  final String? hint;
  final String? helperText;
  final String? suffixText;
  final bool alignLabelWithHint;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final AutovalidateMode? autovalidateMode;
  final TextEditingController? controller;
  final bool autocorrect;
  final int? minLines;
  final int? maxLines;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helperText,
        suffixText: suffixText,
        alignLabelWithHint: alignLabelWithHint,
      ),
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      autovalidateMode: autovalidateMode,
      autocorrect: autocorrect,
      minLines: minLines,
      maxLines: maxLines,
      validator: validator,
      onChanged: onChanged,
    );
  }
}
