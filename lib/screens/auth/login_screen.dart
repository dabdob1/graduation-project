import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../controllers/login_controller.dart';
import '../../models/login_credentials.dart';
import '../../theme/app_colors.dart';
import 'auth_design_tokens.dart';
import 'widgets/auth_decorations.dart';
import 'widgets/auth_input_field.dart';
import 'widgets/auth_subtitle.dart';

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
    if (accepted) {
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil<void>('/patients', (route) => false);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _controller.errorMessage ??
              'Check your email and password, then try again.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      resizeToAvoidBottomInset: false,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final screenHeight = constraints.maxHeight;
          final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
          final screenScale = math
              .min(
                screenWidth / AuthDesignTokens.referenceWidth,
                screenHeight / AuthDesignTokens.referenceHeight,
              )
              .clamp(AuthDesignTokens.minimumScreenScale, 1.0)
              .toDouble();
          final contentWidth =
              (screenWidth *
                      AuthDesignTokens.loginFormWidth /
                      AuthDesignTokens.referenceWidth /
                      screenScale)
                  .clamp(0.0, AuthDesignTokens.loginFormWidth)
                  .toDouble();

          return ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                const AuthDecorations(),
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  left: 0,
                  right: 0,
                  top: 0,
                  bottom: keyboardInset,
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: ConstrainedBox(
                      // Keep the form centered against the full screen while
                      // the visible scroll area ends above the keyboard.
                      constraints: BoxConstraints(minHeight: screenHeight),
                      child: Center(
                        child: Transform.scale(
                          scale: screenScale,
                          child: Transform.translate(
                            offset: Offset(
                              0.5,
                              AuthDesignTokens.loginVerticalOffset,
                            ),
                            child: SizedBox(
                              width: contentWidth,
                              child: _LoginForm(
                                controller: _controller,
                                onSubmit: _submit,
                                onForgotPassword: () => Navigator.of(
                                  context,
                                ).pushNamed('/forgot-password'),
                                onSignUp: () =>
                                    Navigator.of(context).pushNamed('/signup'),
                              ),
                            ),
                          ),
                        ),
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
          const _LoginHeader(),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthInputField(
                label: 'Email',
                hint: 'Enter your Email',
                iconAsset: 'assets/figma/auth/icon_email.svg',
                iconWidth: AuthDesignTokens.emailIconSize.width,
                iconHeight: AuthDesignTokens.emailIconSize.height,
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
                    iconWidth: AuthDesignTokens.lockIconSize.width,
                    iconHeight: AuthDesignTokens.lockIconSize.height,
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
                    height: AuthDesignTokens.primaryButtonHeight,
                    child: FilledButton(
                      onPressed: controller.isSubmitting ? null : onSubmit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.all(8),
                        backgroundColor: AppColors.shadowBlue,
                        disabledBackgroundColor: AppColors.shadowBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AuthDesignTokens.primaryButtonRadius,
                          ),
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
                                fontSize:
                                    AuthDesignTokens.primaryButtonFontSize,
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
                              fontSize: AuthDesignTokens.auxiliaryFontSize,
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
          width: AuthDesignTokens.loginLogoSlot.width,
          height: AuthDesignTokens.loginLogoSlot.height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: AuthDesignTokens.loginLogoOffset.dx,
                top: AuthDesignTokens.loginLogoOffset.dy,
                child: SvgPicture.asset(
                  'assets/figma/auth/login_logo_frame.svg',
                  width: AuthDesignTokens.loginLogoArtwork.width,
                  height: AuthDesignTokens.loginLogoArtwork.height,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AuthDesignTokens.headerLogoGap),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: AuthDesignTokens.titleSlotHeight,
              width: double.infinity,
              child: Text(
                'Welcome back',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.shadowBlue,
                  fontSize: AuthDesignTokens.titleSize,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(height: AuthDesignTokens.titleSubtitleGap),
            const AuthSubtitle(
              text: 'Log in to stay connected and\nkeep your loved ones safe.',
            ),
          ],
        ),
      ],
    );
  }
}
