import 'package:flutter/material.dart';

class CustomTextFormFieldPassword extends StatefulWidget {
  const CustomTextFormFieldPassword({
    super.key,
    this.labelText,
    this.tooltip,
    this.controller,
    this.validator,
    this.onChanged,
    this.errorText,
    this.isDense = true,
    this.onFieldSubmitted,
  });

  final TextEditingController? controller;
  final String? labelText;
  final String? tooltip;
  final String? Function(String? text)? validator;
  final Function(String? value)? onChanged;
  final String? errorText;
  final bool? isDense;
  final Function(String? value)? onFieldSubmitted;

  @override
  State<CustomTextFormFieldPassword> createState() =>
      _CustomTextFormFieldPasswordState();
}

class _CustomTextFormFieldPasswordState
    extends State<CustomTextFormFieldPassword> {
  bool passVisible = false;

  void _togglePassVisible() {
    setState(() {
      passVisible = !passVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: !passVisible,
      controller: widget.controller,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        labelText: widget.labelText,
        prefixIcon: const Icon(Icons.vpn_key),
        errorText: widget.errorText,
        isDense: widget.isDense,
        suffixIcon: IconButton(
          onPressed: _togglePassVisible,
          icon: Icon(passVisible
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined),
          tooltip: widget.tooltip,
        ),
      ),
    );
  }
}
