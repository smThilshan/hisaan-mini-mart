import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mart/config/spacing/app_spacing.dart';
import 'package:mini_mart/core/router/app_router.dart';
import 'package:mini_mart/core/validation/validators.dart';
import 'package:mini_mart/presentation/widgets/app_button.dart';
import 'package:mini_mart/presentation/widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  bool get _isValid {
    return Validators.validateEmail(_emailController.text) == null &&
        Validators.validatePassword(_passwordController.text) == null;
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      context.go(AppRouter.products);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: () => setState(() {}),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppTextField(
                controller: _emailController,
                label: 'Email',
                validator: Validators.validateEmail,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _passwordController,
                label: 'Password',
                obscureText: true,
                validator: Validators.validatePassword,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                text: 'Login',
                isLoading: _isLoading,
                onPressed: _isValid && !_isLoading ? _login : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
