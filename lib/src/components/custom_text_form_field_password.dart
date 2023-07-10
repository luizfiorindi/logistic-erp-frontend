import 'package:flutter/material.dart';

class CustomTextFormFieldPassword extends StatefulWidget {
  const CustomTextFormFieldPassword(
      {super.key,
      this.labelText,
      this.tooltip,
      this.passController,
      this.validator});

  final TextEditingController? passController;
  final String? labelText;
  final String? tooltip;
  final String? Function(String? text)? validator;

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
      controller: widget.passController,
      validator: widget.validator,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        labelText: widget.labelText,
        prefixIcon: const Icon(Icons.vpn_key),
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
