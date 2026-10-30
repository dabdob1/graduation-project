import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../controllers/signup2_controller.dart';
import '../../models/signup_details.dart';
import '../../models/signup_account_credentials.dart';
import '../../theme/app_colors.dart';
import 'widgets/auth_decorations.dart';
import 'widgets/auth_input_field.dart';

/// Email and password step of the CareLoop sign-up flow.
class SignUp2Screen extends StatefulWidget {
  const SignUp2Screen({required this.details, super.key});

  final SignUpDetails details;

  @override
  State<SignUp2Screen> createState() => _SignUp2ScreenState();
}

class _SignUp2ScreenState extends State<SignUp2Screen> {
  late final SignUp2Controller _controller;

  @override
  void initState() {
    super.initState();
    _controller = SignUp2Controller(details: widget.details)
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          accepted
              ? 'Account created successfully in demo mode.'
              : 'Please check your email and passwords.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      body: LayoutBuilder(
        builder: (context, constraints) => ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              const AuthDecorations(),
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(top: 125, bottom: 24),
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
                            const _SignUp2Header(),
                            const SizedBox(height: 24),
                            AuthInputField(
                              label: 'Email',
                              hint: 'Enter your Email',
                              iconAsset: 'assets/figma/auth/icon_email.svg',
                              iconWidth: 20,
                              iconHeight: 16,
                              controller: _controller.emailController,
                              validator: SignUpAccountValidation.email,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),
                            AuthInputField(
                              label: 'Password',
                              hint: 'Enter your Password',
                              iconAsset: 'assets/figma/auth/icon_lock.svg',
                              iconWidth: 16,
                              iconHeight: 18,
                              controller: _controller.passwordController,
                              validator: SignUpAccountValidation.password,
                              obscureText: _controller.obscurePassword,
                              onVisibilityPressed:
                                  _controller.togglePasswordVisibility,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),
                            AuthInputField(
                              label: 'Confirm Password',
                              hint: 'Confirm your Password',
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
                            const SizedBox(height: 40),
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
                                        'Sign up',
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

class _SignUp2Header extends StatelessWidget {
  const _SignUp2Header();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 84,
      child: Column(
        children: [
          const SizedBox(
            height: 34,
            width: double.infinity,
            child: Text(
              'Almost There!',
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
          SizedBox(
            height: 42,
            child: Text(
              'Just a few more details to complete your profile and start keeping your loved ones safe.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.mutedText,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
