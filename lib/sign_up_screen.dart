import 'package:flutter/material.dart';

import 'sign_in_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/app_widgets.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Create Your\nAccount',
      subtitle: 'Fill in the details to get started.',
      footer: AuthFooter(
        prompt: 'Already have an account?',
        actionLabel: 'Sign in',
        onAction: () => Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const SignInScreen()),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthField(
            label: 'Full Name',
            hint: 'Enter your full name',
            icon: Icons.person_outline,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: AppSpacing.md),
          const AuthField(
            label: 'Phone or Gmail',
            hint: 'Enter your phone or email',
            icon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: AppSpacing.md),
          const AuthField(
            label: 'Password',
            hint: 'Create a password',
            icon: Icons.lock_outline,
            obscure: true,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: AppSpacing.md),
          const AuthField(
            label: 'Confirm Password',
            hint: 'Repeat your password',
            icon: Icons.lock_outline,
            obscure: true,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: AppSpacing.xl),
          GradientButton(
            label: 'SIGN UP',
            // TODO: implement sign-up logic here.
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
