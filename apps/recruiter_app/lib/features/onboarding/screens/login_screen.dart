/// BigUp V3 Recruiter App — Login Screen (S06)
/// Email + password login with biometric option.
/// All mock — tapping Sign In always navigates to the recruiter dashboard.
/// TODO(backend): Replace navigation with real auth call to POST /api/v3/auth/login
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding.copyWith(
            top: AppSpacing.xxl,
            bottom: AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Big-Up logo centered at top
              Center(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/icons/app_icon.png',
                      package: 'shared',
                      width: 60,
                      height: 60,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Big-Up',
                      style: AppTypography.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              Text(
                'Welcome Back', // l10n: login_title
                style: AppTypography.displayLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Sign in to find talent', // l10n: login_subtitle
                style: AppTypography.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: AppSpacing.xl),

              // Email field
              Text(
                'Email',
                style: AppTypography.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ), // l10n: label_email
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

              // Password field
              Text(
                'Password',
                style: AppTypography.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ), // l10n: label_password
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.sm),

              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => context.push(SharedRoutes.forgotPassword),
                  child: Text(
                    'Forgot Password?', // l10n: forgot_password
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.primaryLight,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Sign In button — mock, always succeeds
              PrimaryButton(
                label: 'Sign In', // l10n: btn_sign_in
                // TODO(backend): Validate credentials and call auth API
                onTap: () => context.go(RecruiterRoutes.home),
              ),

              const SizedBox(height: AppSpacing.md),

              Center(
                child: Text(
                  'or', // l10n: or_divider
                  style: AppTypography.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Biometric login
              _BiometricButton(
                // TODO(backend): Trigger biometric auth
                onTap: () => context.go(RecruiterRoutes.home),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Sign up link
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Don't have an account? ", // l10n: no_account
                      style: AppTypography.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    GestureDetector(
                      onTap: () => context.push(SharedRoutes.signup),
                      child: Text(
                        'Sign Up', // l10n: btn_sign_up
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

/// Biometric sign-in button (fingerprint icon).
class _BiometricButton extends StatelessWidget {
  final VoidCallback? onTap;

  const _BiometricButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSpacing.minTapTarget,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          border: Border.all(color: AppColors.divider),
          borderRadius: AppSpacing.borderRadiusButton,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.fingerprint,
              color: AppColors.primaryLight,
              size: 24,
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'Sign in with Biometrics', // l10n: btn_biometric
              style: AppTypography.labelLarge.copyWith(
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
