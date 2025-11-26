import 'package:flutter/material.dart';

class BasicInput extends StatelessWidget {
  final TextEditingController controller;
  final bool obscure;
  final String hint;

  const BasicInput({
    super.key,
    required this.controller,
    required this.hint,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        hintText: hint,
      ),
    );
  }
}