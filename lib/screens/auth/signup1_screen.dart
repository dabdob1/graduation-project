import 'package:flutter/material.dart';

import '../../controllers/signup1_controller.dart';
import '../../models/signup_details.dart';
import '../../theme/app_colors.dart';
import 'widgets/auth_decorations.dart';
import 'widgets/auth_input_field.dart';

/// First personal-details step of the CareLoop sign-up flow.
class SignUp1Screen extends StatefulWidget {
  const SignUp1Screen({super.key});

  @override
  State<SignUp1Screen> createState() => _SignUp1ScreenState();
}

class _SignUp1ScreenState extends State<SignUp1Screen> {
  late final SignUp1Controller _controller;

  @override
  void initState() {
    super.initState();
    _controller = SignUp1Controller()..addListener(_refresh);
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
    final details = await _controller.submit();
    if (!mounted) return;
    if (details != null) {
      await Navigator.of(context).pushNamed('/signup2', arguments: details);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please check the information you entered.'),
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
                            const _SignUpHeader(),
                            const SizedBox(height: 24),
                            AuthInputField(
                              label: 'Full Name',
                              hint: 'Enter your full name',
                              iconAsset: 'assets/figma/auth/icon_user.svg',
                              iconWidth: 16,
                              iconHeight: 18,
                              controller: _controller.fullNameController,
                              validator: SignUpValidation.fullName,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),
                            AuthInputField(
                              label: 'Phone Number',
                              hint: 'Enter your phone number',
                              iconAsset: 'assets/figma/auth/icon_phone.svg',
                              iconWidth: 16,
                              iconHeight: 22,
                              controller: _controller.phoneController,
                              validator: SignUpValidation.phoneNumber,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),
                            AuthInputField(
                              label: 'Age',
                              hint: 'Enter your age',
                              iconAsset: 'assets/figma/auth/icon_age_gate.svg',
                              iconWidth: 21,
                              iconHeight: 18,
                              controller: _controller.ageController,
                              validator: SignUpValidation.age,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),
                            AuthInputField(
                              label: 'Address',
                              hint: 'Enter your address',
                              iconAsset: 'assets/figma/auth/icon_home_alt1.svg',
                              iconWidth: 20,
                              iconHeight: 20,
                              controller: _controller.addressController,
                              validator: SignUpValidation.address,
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
                                        'Next',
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
                                onTap: () => Navigator.of(context).maybePop(),
                                child: Center(
                                  child: RichText(
                                    text: const TextSpan(
                                      style: TextStyle(
                                        fontFamily: 'Nunito',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'Already have an account ?',
                                          style: TextStyle(
                                            color: AppColors.navy,
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' ',
                                          style: TextStyle(
                                            color: AppColors.shadowBlue,
                                          ),
                                        ),
                                        TextSpan(
                                          text: 'Login',
                                          style: TextStyle(
                                            color: AppColors.shadowBlue,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ],
                                    ),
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
            ],
          ),
        ),
      ),
    );
  }
}

class _SignUpHeader extends StatelessWidget {
  const _SignUpHeader();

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
              'Create Your Account',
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
              'Join Care loop to stay connected with your loved ones and help keep them safe.',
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
