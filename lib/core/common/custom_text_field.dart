import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  // Instance fields: these declare what type of data each instance of CustomTextField holds.
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;

  // Constructor:
  // Using `required this.controller` (and `this.hintText`, etc.) is Dart's shorthand that (1) creates a named parameter for the constructor and (2) assigns that parameter value to the instance field with the same name.
  // This does NOT declare the variable twice — the field is declared above and the constructor parameter simply initializes that field.
  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.focusNode,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      focusNode: focusNode, // Pass the FocusNode here to control/observe focus externally.
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
