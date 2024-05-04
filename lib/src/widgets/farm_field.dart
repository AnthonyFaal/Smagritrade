import 'package:flutter/material.dart';

class CustomFarmTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final FormFieldValidator<String>? validator;
  final Widget? suffix;

  const CustomFarmTextField({
    required this.controller,
    required this.hintText,
    this.validator,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width*0.8,
  decoration: BoxDecoration(
    color: Colors.white, // Set background color
    borderRadius: BorderRadius.circular(10), // Set border radius
  ),
  child: TextFormField(
    controller: controller,
    decoration: InputDecoration(
      hintText: hintText,
      suffixIcon: suffix,
      border: InputBorder.none, // Remove the border line
      contentPadding: EdgeInsets.symmetric(horizontal: 16.0), // Adjust content padding if needed
    ),
    validator: validator,
  ),
);

  }
}