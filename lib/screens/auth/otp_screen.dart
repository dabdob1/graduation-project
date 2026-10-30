import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../controllers/otp_controller.dart';
import '../../theme/app_colors.dart';
import 'widgets/auth_decorations.dart';

/// Four-digit email verification screen.
class OtpScreen extends StatefulWidget {
  const OtpScreen({required this.email, super.key});

  final String email;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late final OtpController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OtpController(email: widget.email)..addListener(_refresh);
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

  Future<void> _verify() async {
    if (_controller.code.length != 4) {
      _showMessage('Enter the 4-digit verification code.');
      return;
    }
    final accepted = await _controller.verify();
    if (!mounted) return;
    _showMessage(
      accepted
          ? 'Code verified in demo mode.'
          : 'We could not verify that code. Try again.',
    );
  }

  Future<void> _resend() async {
    final sent = await _controller.resend();
    if (!mounted) return;
    _showMessage(
      sent
          ? 'A new verification code was sent in demo mode.'
          : 'We could not resend the code. Try again.',
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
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
                  padding: const EdgeInsets.only(top: 150, bottom: 24),
                  child: Center(
                    child: SizedBox(
                      width: (constraints.maxWidth - 47)
                          .clamp(0.0, 328.0)
                          .toDouble(),
                      child: Column(
                        children: [
                          const _OtpHeader(),
                          const SizedBox(height: 22),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(4, _buildDigitBox),
                          ),
                          const SizedBox(height: 39),
                          SizedBox(
                            width: double.infinity,
                            height: 43,
                            child: FilledButton(
                              onPressed: _controller.isVerifying
                                  ? null
                                  : _verify,
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.all(8),
                                backgroundColor: AppColors.shadowBlue,
                                disabledBackgroundColor: AppColors.shadowBlue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: _controller.isVerifying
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
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 17,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: _controller.isResending ? null : _resend,
                              child: Center(
                                child: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(
                                      fontFamily: 'Nunito',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      height: 1,
                                    ),
                                    children: [
                                      const TextSpan(
                                        text: "Didn't get OTP ? ",
                                        style: TextStyle(
                                          color: AppColors.shadowBlack,
                                        ),
                                      ),
                                      TextSpan(
                                        text: _controller.isResending
                                            ? 'Sending...'
                                            : 'Resend OTP',
                                        style: const TextStyle(
                                          color: AppColors.shadowBlue,
                                          decoration: TextDecoration.underline,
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

  Widget _buildDigitBox(int index) {
    return Focus(
      onKeyEvent: (node, event) => _controller.handleKey(index, event),
      child: Container(
        width: 70,
        height: 82,
        decoration: BoxDecoration(
          color: AppColors.pageIndicator,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: TextField(
          controller: _controller.codeControllers[index],
          focusNode: _controller.focusNodes[index],
          onChanged: (value) => _controller.handleDigitChanged(index, value),
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          showCursor: false,
          style: const TextStyle(
            color: AppColors.navy,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            border: InputBorder.none,
            counterText: '',
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }
}

class _OtpHeader extends StatelessWidget {
  const _OtpHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 34,
          width: double.infinity,
          child: Text(
            'Enter OTP',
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
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 42),
          child: Text(
            "We've sent a verification code to your email. Enter the code below to verify your identity and continue.",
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
    );
  }
}
