// ignore: file_names

import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.hint,
    this.validator,
    this.controller,
  });

  final String? hint;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      // The validator receives the text that the user has entered.
      validator: validator,
      decoration: InputDecoration(hintText: hint),
    );
  }
}
