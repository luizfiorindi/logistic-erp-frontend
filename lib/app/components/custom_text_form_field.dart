import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.validator,
    this.controller,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.hintText,
    this.onChanged,
    this.errorText,
    this.isDense = true,
    this.initialValue,
    this.readOnly = false,
    this.inputFormatters,
    this.onFieldSubmitted,
  });

  final String? Function(String? text)? validator;
  final TextEditingController? controller;
  final String? labelText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? hintText;
  final Function(String? value)? onChanged;
  final String? errorText;
  final bool? isDense;
  final String? initialValue;
  final bool readOnly;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String? value)? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      initialValue: initialValue,
      readOnly: readOnly,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText,
        errorText: errorText,
        isDense: isDense,
      ),
    );
  }
}
