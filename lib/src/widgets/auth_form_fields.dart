import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final Widget? leading;
  
  const CustomTextField({
    required this.controller,
    required this.labelText,
    this.validator,
    this.obscureText = false,
    this.leading, 
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: leading, 
         border: OutlineInputBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(20.0), // Adjust the border radius as needed
    ),
    borderSide: BorderSide(
      width: 2.0,
    ),
  ),
      ),
      validator: validator,
      obscureText: obscureText,
    );
  }
}

