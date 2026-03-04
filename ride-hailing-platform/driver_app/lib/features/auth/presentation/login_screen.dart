import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DriverLoginScreen extends StatelessWidget {
  const DriverLoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Driver Login')),
    body: Center(child: ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Login'))),
  );
}
