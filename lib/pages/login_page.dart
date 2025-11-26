import 'package:flutter/material.dart';
import '../design/templates/basic_screen.dart';
import '../design/organisms/login_form.dart';
import '../design/atoms/basic_button.dart';
import '../global/global_state.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  void login() {
    if (userCtrl.text.isEmpty || passCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complete todos los campos")),
      );
      return;
    }

    final ok = GlobalState.instance.setCredentials(userCtrl.text.trim(), passCtrl.text.trim());
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Usuario o contraseña inválidos (turquesa/1234, azul/1234, naranja/1234)")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Inicio de sesión correcto")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  void dispose() {
    userCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BasicScreen(
      title: "Login",
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LoginForm(
              userController: userCtrl,
              passController: passCtrl,
            ),
            const SizedBox(height: 20),
            BasicButton(label: "Ingresar", onPressed: login),
          ],
        ),
      ),
    );
  }
}