import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  String label;
  IconData prefixIcon;
  IconData sufixIcon;
  TextEditingController controller;
  bool obscure;
  CustomField({
    required this.label,
    required this.controller,
    required this.prefixIcon,
    required this.sufixIcon,
    this.obscure = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please fill data";
        } else if (label == "Name" && value.length < 3) {
          return "Name must be at least 3 characters";
        } else if (label == "Email" && !value.contains("@gmail.com")) {
          return "Enter a valid Email";
        } else if (label == "Password" && value.length < 8) {
          return "Password must be more than 8 characters";
        }
        return null;
      },
      obscureText: obscure,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        labelText: label,
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(sufixIcon),
      ),
    );
  }
}
