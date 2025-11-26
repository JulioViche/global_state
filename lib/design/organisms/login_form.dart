import 'package:flutter/material.dart';
import '../molecules/labeled_input.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController userController;
  final TextEditingController passController;

  const LoginForm({
    super.key,
    required this.userController,
    required this.passController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabeledInput(label: "Usuario", controller: userController),
        const SizedBox(height: 16),
        LabeledInput(label: "Contraseña", controller: passController, obscure: true),
      ],
    );
  }
}