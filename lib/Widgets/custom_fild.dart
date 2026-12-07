import 'package:flutter/material.dart';

class CustomFild extends StatelessWidget {
  final String labe;
  final TextEditingController controller;
  final IconData prfixIcon;
  final IconData sufuxIcon;
  final bool ousure;

  const CustomFild({
    super.key,
    required this.labe,
    required this.controller,
    required this.prfixIcon,
    required this.sufuxIcon,
    this.ousure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please fill $labe";
        } else if (labe == "Name" && value.length < 2) {
          return "Name must be at least 2 characters";
        } else if (labe == "Email" &&
            !RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$").hasMatch(value)) {
          return "Enter a valid email";
        } else if (labe == "Phone" &&
            !RegExp(r"^[0-9+\s-]{7,15}$").hasMatch(value)) {
          return "Enter a valid phone number";
        } else if (labe == "Password" && value.length < 8) {
          return "Password must be at least 8 characters";
        }
        return null;
      },
      obscureText: ousure,
      decoration: InputDecoration(
        labelText: labe,
        prefixIcon: Icon(prfixIcon),
        suffixIcon: Icon(sufuxIcon),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
