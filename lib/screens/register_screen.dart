import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _pwController = TextEditingController();
  final _authService = AuthService();

  void register() async {
    try {
      await _authService.signUpWithEmailPassword(
        _emailController.text, 
        _pwController.text, 
        _nameController.text
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Регистрация")),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(hintText: "Имя")),
            TextField(controller: _emailController, decoration: const InputDecoration(hintText: "Email")),
            TextField(controller: _pwController, obscureText: true, decoration: const InputDecoration(hintText: "Пароль")),
            const SizedBox(height: 25),
            ElevatedButton(onPressed: register, child: const Text("Создать аккаунт")),
          ],
        ),
      ),
    );
  }
}