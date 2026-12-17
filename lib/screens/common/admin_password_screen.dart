import 'package:flutter/material.dart';
import '../admin/admin_home_screen.dart';

class AdminPasswordScreen extends StatefulWidget {
  final String phoneNumber;

  const AdminPasswordScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  State<AdminPasswordScreen> createState() => _AdminPasswordScreenState();
}

class _AdminPasswordScreenState extends State<AdminPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _errorMessage;

  String? get _expectedPassword {
    switch (widget.phoneNumber) {
      case '9657741742':
        return '797232';
      case '7972326686':
        return '965774';
      default:
        return null;
    }
  }

  void _verifyPassword() {
    final expectedPassword = _expectedPassword;

    if (expectedPassword != null &&
        _passwordController.text.trim() == expectedPassword) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminHomeScreen()),
      );
      return;
    }

    setState(() {
      _errorMessage = 'पासवर्ड चुकीचा आहे. पुन्हा प्रयत्न करा.';
      _passwordController.clear();
    });
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Testing Login')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              const Icon(Icons.admin_panel_settings, size: 64),
              const SizedBox(height: 20),
              const Text(
                'Admin पासवर्ड',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '+91 ${widget.phoneNumber}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                keyboardType: TextInputType.number,
                maxLength: 6,
                onSubmitted: (_) => _verifyPassword(),
                decoration: InputDecoration(
                  labelText: '6 अंकी पासवर्ड',
                  border: const OutlineInputBorder(),
                  errorText: _errorMessage,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _verifyPassword,
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}