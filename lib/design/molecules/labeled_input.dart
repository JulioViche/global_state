import 'package:flutter/material.dart';
import '../atoms/basic_input.dart';

class LabeledInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscure;

  const LabeledInput({
    super.key,
    required this.label,
    required this.controller,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 8),
        BasicInput(
          controller: controller,
          hint: label,
          obscure: obscure,
        ),
      ],
    );
  }
}