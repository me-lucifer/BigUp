/// BigUp V3 Recruiter App — Sign Up Screen (S07)
/// Registration form — company name, full name, email, password, confirm password.
/// Mock — always navigates to email verification on submit.
/// TODO(backend): Replace with real POST /api/v3/auth/signup
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _companyController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding.copyWith(
            top: AppSpacing.lg,
            bottom: AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create Account', // l10n: signup_title
                style: AppTypography.displayLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Join Big-Up and find verified talent', // l10n: signup_subtitle
                style: AppTypography.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: AppSpacing.xl),

              // Full name
              Text('Full Name', style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: label_name
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  hintText: 'Kofi Adu',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Company name
              Text('Company Name', style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: label_company
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _companyController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  hintText: 'e.g. TechCorp Abidjan',
                  prefixIcon: Icon(Icons.business_outlined),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Email
              Text('Email', style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: label_email
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'your@email.com',
                  prefixIcon: Icon(Icons.mail_outline),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Password
              Text('Password', style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: label_password
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    ),
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Confirm password
              Text('Confirm Password', style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: label_confirm_password
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _confirmController,
                obscureText: _obscureConfirm,
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirm ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    ),
                    onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Create account — mock, always succeeds
              PrimaryButton(
                label: 'Create Account', // l10n: btn_create_account
                // TODO(backend): Validate fields and call signup API
                onTap: () => context.go(SharedRoutes.verify),
              ),

              const SizedBox(height: AppSpacing.md),

              // Sign in link
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Already have an account? ', // l10n: have_account
                      style: AppTypography.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    GestureDetector(
                      onTap: () => context.go(SharedRoutes.login),
                      child: Text(
                        'Sign In', // l10n: btn_sign_in
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.primaryLight,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
