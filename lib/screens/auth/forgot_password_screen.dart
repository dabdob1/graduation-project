import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../controllers/forgot_password_controller.dart';
import '../../models/login_credentials.dart';
import '../../theme/app_colors.dart';
import 'widgets/auth_decorations.dart';
import 'widgets/auth_input_field.dart';
import 'widgets/auth_keyboard_viewport.dart';
import 'widgets/auth_subtitle.dart';

/// Password recovery screen matching the Figma Forgot Password frame.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final ForgotPasswordController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ForgotPasswordController()..addListener(_refresh);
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
      await Navigator.of(
        context,
      ).pushNamed('/otp', arguments: _controller.emailController.text.trim());
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Enter a valid email address to continue.')),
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
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: Transform.translate(
                      offset: const Offset(0.5, -132.5),
                      child: SizedBox(
                        width: (constraints.maxWidth - 47)
                            .clamp(0.0, 328.0)
                            .toDouble(),
                        child: Form(
                          key: _controller.formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const _ForgotPasswordHeader(),
                              const SizedBox(height: 24),
                              AuthInputField(
                                label: 'Email',
                                hint: 'Enter your Email',
                                iconAsset: 'assets/figma/auth/icon_email.svg',
                                iconWidth: 20,
                                iconHeight: 16,
                                controller: _controller.emailController,
                                validator: LoginValidation.email,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.done,
                              ),
                              const SizedBox(height: 24),
                              SizedBox(
                                height: 43,
                                child: FilledButton(
                                  onPressed: _controller.isSubmitting
                                      ? null
                                      : _submit,
                                  style: FilledButton.styleFrom(
                                    padding: const EdgeInsets.all(8),
                                    backgroundColor: AppColors.shadowBlue,
                                    disabledBackgroundColor:
                                        AppColors.shadowBlue,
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
                                          'Continue',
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

class _ForgotPasswordHeader extends StatelessWidget {
  const _ForgotPasswordHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 34,
          width: double.infinity,
          child: Text(
            'Forget Password',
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
              "No worries! Enter your email address, and we'll send\nyou an OTP to reset your password.",
        ),
      ],
    );
  }
}
