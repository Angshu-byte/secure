import 'package:flutter/material.dart';

class AuthField extends StatelessWidget {
  final String hinText;
  final bool obscureText;
  final TextEditingController controller;
  const AuthField({
    super.key,
    required this.hinText,
    this.obscureText = false,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(hintText: hinText),
      obscureText: obscureText,
      validator: (value) {
        if (value!.isEmpty) {
          return "$hinText is missing";
        }
        return null;
      },
    );
  }
}
