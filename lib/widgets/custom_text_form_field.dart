import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool? obscureText;
  const CustomTextFormField({
    super.key, 
    required this.title, 
    required this.controller, 
    this.validator, 
    this.obscureText=false,
    });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText!,
      validator: validator,
      decoration: InputDecoration(
        label: Text(title),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        )
      ),
    );
  }
}