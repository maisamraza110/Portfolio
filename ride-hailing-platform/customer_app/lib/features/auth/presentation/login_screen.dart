import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Customer Login')),
    body: Center(child: ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Login'))),
  );
}
