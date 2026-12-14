import 'package:flutter/material.dart';

import 'sign_up_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/app_widgets.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Hello\nSign in!',
      subtitle: 'Welcome back, you have been missed.',
      footer: AuthFooter(
        prompt: "Don't have an account?",
        actionLabel: 'Sign up',
        onAction: () => Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const SignUpScreen()),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthField(
            label: 'Gmail',
            hint: 'Enter your email',
            icon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: AppSpacing.md),
          const AuthField(
            label: 'Password',
            hint: 'Enter your password',
            icon: Icons.lock_outline,
            obscure: true,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                // TODO: implement forgot-password flow.
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.deep,
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Text('Forgot Password?'),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          GradientButton(
            label: 'SIGN IN',
            // TODO: implement sign-in logic here.
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
