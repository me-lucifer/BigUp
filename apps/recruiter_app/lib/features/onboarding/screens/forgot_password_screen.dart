/// BigUp V3 Recruiter App — Forgot Password Screen (S09)
/// Email input for password reset flow.
/// Mock — always shows success message on send.
/// TODO(backend): Call POST /api/v3/auth/forgot-password
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSend() {
    // TODO(backend): Call forgot password API with _emailController.text
    setState(() => _sent = true);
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
        child: Padding(
          padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg),
          child: _sent ? _buildSuccessState(context) : _buildFormState(),
        ),
      ),
    );
  }

  Widget _buildFormState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Lock icon
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.lock_reset, color: AppColors.primaryLight, size: 32),
        ),

        const SizedBox(height: AppSpacing.lg),

        Text(
          'Forgot Password?', // l10n: forgot_title
          style: AppTypography.displayLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          "Enter your email and we'll send you a reset link.", // l10n: forgot_subtitle
          style: AppTypography.bodyMedium,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        const SizedBox(height: AppSpacing.xl),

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

        const SizedBox(height: AppSpacing.xl),

        PrimaryButton(
          label: 'Send Reset Link', // l10n: btn_send_reset
          onTap: _onSend,
        ),
      ],
    );
  }

  Widget _buildSuccessState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 50),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Link Sent!', // l10n: forgot_success_title
            style: AppTypography.displayLarge,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Check your inbox for the password reset link.', // l10n: forgot_success_subtitle
            style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxl),
          PrimaryButton(
            label: 'Back to Login', // l10n: btn_back_login
            onTap: () => context.go(SharedRoutes.login),
          ),
        ],
      ),
    );
  }
}
