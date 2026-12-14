import 'package:flutter/material.dart';

import 'calculator_screen.dart';
import 'sign_in_screen.dart';
import 'sign_up_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/app_widgets.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _go(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: _buildDrawer(context),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.gradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              children: [
                const Spacer(flex: 2),
                Image.asset('assets/logo.png', width: 190),
                const SizedBox(height: AppSpacing.xl),
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const Text(
                  'Sign in to continue, or create a new\naccount to get started.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: AppColors.white70,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                SolidButton(
                  label: 'SIGN IN',
                  onPressed: () => _go(context, const SignInScreen()),
                ),
                const SizedBox(height: AppSpacing.md),
                OutlineGlassButton(
                  label: 'SIGN UP',
                  onPressed: () => _go(context, const SignUpScreen()),
                ),
                const SizedBox(height: AppSpacing.md),
                OutlineGlassButton(
                  label: 'Calculator',
                  onPressed: () => _go(context, const CalculatorScreen()),
                ),
                const Spacer(flex: 3),
                const Text(
                  'Login with Social Media',
                  style: TextStyle(fontSize: 14, color: AppColors.white70),
                ),
                const SizedBox(height: AppSpacing.md),
                Image.asset('assets/social.png', height: 40),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    void go(Widget screen) {
      Navigator.pop(context); // Close the drawer
      _go(context, screen);
    }

    Widget item({
      required IconData icon,
      required String title,
      required VoidCallback onTap,
    }) {
      return ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.inputFill,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        onTap: onTap,
      );
    }

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(gradient: AppColors.gradient),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.white24,
                  child: Text(
                    'JD',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'John Doe',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'john.doe@example.com',
                        style: TextStyle(
                          color: AppColors.white70,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          item(
            icon: Icons.login,
            title: 'Sign In',
            onTap: () => go(const SignInScreen()),
          ),
          item(
            icon: Icons.person_add,
            title: 'Sign Up',
            onTap: () => go(const SignUpScreen()),
          ),
          item(
            icon: Icons.calculate,
            title: 'Calculator',
            onTap: () => go(const CalculatorScreen()),
          ),
          const Divider(indent: AppSpacing.lg, endIndent: AppSpacing.lg),
          item(
            icon: Icons.logout,
            title: 'Logout',
            // TODO: implement logout logic here.
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
