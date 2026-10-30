import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../controllers/login_controller.dart';
import '../../models/login_credentials.dart';
import '../../theme/app_colors.dart';
import 'widgets/auth_input_field.dart';

/// Login view for the CareLoop authentication flow.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginController _controller;

  @override
  void initState() {
    super.initState();
    _controller = LoginController()..addListener(_refresh);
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
              ? 'Login details accepted in demo mode.'
              : 'Check your email and password, then try again.',
        ),
      ),
    );
  }

  void _showUnavailableMessage(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature will be available in a later step.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final screenHeight = constraints.maxHeight;
          final contentWidth = (screenWidth - 47).clamp(0.0, 328.0).toDouble();

          return ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: AppColors.onboardingBackground),
                Positioned(
                  left: -97.41,
                  top: -99.54,
                  width: 264.555,
                  height: 234.484,
                  child: Center(
                    child: Transform.rotate(
                      angle: 78.32 * 3.141592653589793 / 180,
                      child: SvgPicture.asset(
                        'assets/figma/auth/decoration_top.svg',
                        width: 191.789,
                        height: 230.499,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: screenWidth / 2 + 3.47,
                  top: screenHeight - 133.12,
                  width: 285.758,
                  height: 264.477,
                  child: Center(
                    child: Transform.rotate(
                      angle: 67.88 * 3.141592653589793 / 180,
                      child: SvgPicture.asset(
                        'assets/figma/auth/decoration_bottom.svg',
                        width: 191.789,
                        height: 230.499,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Transform.translate(
                    offset: const Offset(0.5, -15.5),
                    child: SizedBox(
                      width: contentWidth,
                      child: _LoginForm(
                        controller: _controller,
                        onSubmit: _submit,
                        onForgotPassword: () =>
                            _showUnavailableMessage('Password recovery'),
                        onSignUp: () => _showUnavailableMessage('Sign up'),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({
    required this.controller,
    required this.onSubmit,
    required this.onForgotPassword,
    required this.onSignUp,
  });

  final LoginController controller;
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;
  final VoidCallback onSignUp;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _LoginHeader(),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthInputField(
                label: 'Email',
                hint: 'Enter your Email',
                iconAsset: 'assets/figma/auth/icon_email.svg',
                iconWidth: 20,
                iconHeight: 16,
                controller: controller.emailController,
                validator: LoginValidation.email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AuthInputField(
                    label: 'Password',
                    hint: 'Enter your Password',
                    iconAsset: 'assets/figma/auth/icon_lock.svg',
                    iconWidth: 16,
                    iconHeight: 18,
                    controller: controller.passwordController,
                    validator: LoginValidation.password,
                    obscureText: controller.obscurePassword,
                    onVisibilityPressed: controller.togglePasswordVisibility,
                    textInputAction: TextInputAction.done,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      height: 15,
                      child: TextButton(
                        onPressed: onForgotPassword,
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          foregroundColor: AppColors.shadowBlue,
                        ),
                        child: const Text(
                          'Forget password?',
                          style: TextStyle(
                            color: AppColors.shadowBlue,
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            height: 1,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 43,
                    child: FilledButton(
                      onPressed: controller.isSubmitting ? null : onSubmit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.all(8),
                        backgroundColor: AppColors.shadowBlue,
                        disabledBackgroundColor: AppColors.shadowBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: controller.isSubmitting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                height: 1,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 17,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onSignUp,
                      child: Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                            children: [
                              const TextSpan(
                                text: 'Don’t have an Account ?',
                                style: TextStyle(color: AppColors.navy),
                              ),
                              const TextSpan(
                                text: ' ',
                                style: TextStyle(color: AppColors.shadowBlue),
                              ),
                              TextSpan(
                                text: 'Sign up',
                                style: const TextStyle(
                                  color: AppColors.shadowBlue,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: null,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 106,
          height: 114,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: -8.99,
                top: -16.52,
                child: SvgPicture.asset(
                  'assets/figma/auth/login_logo_frame.svg',
                  width: 134.434,
                  height: 133.934,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 84,
          width: double.infinity,
          child: Column(
            children: [
              const SizedBox(
                height: 34,
                width: double.infinity,
                child: Text(
                  'Welcome back',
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
                  'Log in to stay connected and keep your loved ones safe.',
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
        ),
      ],
    );
  }
}
