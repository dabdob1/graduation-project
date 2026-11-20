import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../controllers/reset_password_controller.dart';
import '../../models/reset_password.dart';
import '../../theme/app_colors.dart';
import 'widgets/auth_decorations.dart';
import 'widgets/auth_input_field.dart';
import 'widgets/auth_keyboard_viewport.dart';
import 'widgets/auth_subtitle.dart';

/// New password screen matching the supplied Reset Password design.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({required this.email, super.key});

  final String email;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  late final ResetPasswordController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ResetPasswordController(email: widget.email)
      ..addListener(_refresh);
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_refresh)
      ..dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final accepted = await _controller.submit();
    if (!mounted) return;
    if (accepted) {
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil<void>('/login', (route) => false);
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Password reset successfully in demo mode.'),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Please check your new passwords.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      resizeToAvoidBottomInset: false,
      body: LayoutBuilder(
        builder: (context, constraints) => ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              const AuthDecorations(),
              AuthKeyboardViewport(
                child: Padding(
                  padding: const EdgeInsets.only(top: 150, bottom: 24),
                  child: Center(
                    child: SizedBox(
                      width: (constraints.maxWidth - 47)
                          .clamp(0.0, 328.0)
                          .toDouble(),
                      child: Form(
                        key: _controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const _ResetPasswordHeader(),
                            const SizedBox(height: 24),
                            AuthInputField(
                              label: 'New Password',
                              hint: 'Enter your new Password',
                              iconAsset: 'assets/figma/auth/icon_lock.svg',
                              iconWidth: 16,
                              iconHeight: 18,
                              controller: _controller.newPasswordController,
                              validator: ResetPasswordValidation.password,
                              obscureText: _controller.obscureNewPassword,
                              onVisibilityPressed:
                                  _controller.toggleNewPasswordVisibility,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 24),
                            AuthInputField(
                              label: 'Confirm new Password',
                              hint: 'Confirm your new Password',
                              iconAsset: 'assets/figma/auth/icon_lock.svg',
                              iconWidth: 16,
                              iconHeight: 18,
                              controller: _controller.confirmPasswordController,
                              validator: _controller.validateConfirmation,
                              obscureText: _controller.obscureConfirmPassword,
                              onVisibilityPressed:
                                  _controller.toggleConfirmPasswordVisibility,
                              textInputAction: TextInputAction.done,
                            ),
                            const SizedBox(height: 38),
                            SizedBox(
                              height: 43,
                              child: FilledButton(
                                onPressed: _controller.isSubmitting
                                    ? null
                                    : _submit,
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.all(8),
                                  backgroundColor: AppColors.shadowBlue,
                                  disabledBackgroundColor: AppColors.shadowBlue,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: _controller.isSubmitting
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Submit',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          height: 1,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 27,
                top: 45,
                width: 14,
                height: 24,
                child: Semantics(
                  button: true,
                  label: 'Back',
                  child: InkWell(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Transform.rotate(
                      angle: math.pi,
                      child: SvgPicture.asset(
                        'assets/figma/auth/icon_back.svg',
                        width: 14,
                        height: 24,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResetPasswordHeader extends StatelessWidget {
  const _ResetPasswordHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 34,
          width: double.infinity,
          child: Text(
            'Reset Password',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.shadowBlue,
              fontSize: 28,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 8),
        const AuthSubtitle(
          text:
              "Create a new password to secure your account.\nMake sure it's strong and easy for you to remember.",
        ),
      ],
    );
  }
}
