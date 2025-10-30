import 'package:flutter/material.dart';
import 'package:uptasker/config/theme.dart';
import 'package:uptasker/widgets/custom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios),
                  color: AppTheme.primaryNavy,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),

              const SizedBox(height: 32),

              const Text(
                'Welcome to UpTodo',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryNavy,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              Text(
                'Please login to your account or create\nnew account to continue',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.textGrey,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              CustomButton(
                text: 'LOGIN',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Going to Login...')),
                  );
                },
                isPrimary: true,
                width: double.infinity,
              ),

              const SizedBox(height: 16),

              CustomButton(
                text: 'CREATE ACCOUNT',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Going to Signup...')),
                  );
                },
                isPrimary: false,
                width: double.infinity,
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
