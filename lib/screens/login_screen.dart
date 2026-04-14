import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _pwController = TextEditingController();
  final _authService = AuthService();

  void login() async {
    try {
      await _authService.signInWithEmailPassword(_emailController.text, _pwController.text);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 25),
              TextField(controller: _emailController, decoration: const InputDecoration(hintText: "Email", filled: true, fillColor: Colors.white)),
              const SizedBox(height: 10),
              TextField(controller: _pwController, obscureText: true, decoration: const InputDecoration(hintText: "Пароль", filled: true, fillColor: Colors.white)),
              const SizedBox(height: 25),
              ElevatedButton(onPressed: login, child: const Text("Войти")),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen())),
                child: const Text("Нет аккаунта? Зарегистрироваться"),
              )
            ],
          ),
        ),
      ),
    );
  }
}