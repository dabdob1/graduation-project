import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../auth_design_tokens.dart';
import '../../../theme/app_colors.dart';

/// Labeled field matching the shared authentication input design.
class AuthInputField extends StatelessWidget {
  const AuthInputField({
    required this.label,
    required this.hint,
    required this.iconAsset,
    required this.iconWidth,
    required this.iconHeight,
    required this.controller,
    required this.validator,
    this.obscureText = false,
    this.onVisibilityPressed,
    this.textInputAction,
    this.keyboardType,
    super.key,
  });

  final String label;
  final String hint;
  final String iconAsset;
  final double iconWidth;
  final double iconHeight;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool obscureText;
  final VoidCallback? onVisibilityPressed;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: AuthDesignTokens.fieldLabelHeight,
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.shadowBlue,
              fontSize: AuthDesignTokens.fieldFontSize,
              fontWeight: FontWeight.w600,
              height: 1,
            ),
          ),
        ),
        const SizedBox(height: AuthDesignTokens.fieldLabelGap),
        Container(
          height: AuthDesignTokens.fieldHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.shadowBlue),
            borderRadius: BorderRadius.circular(AuthDesignTokens.fieldRadius),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AuthDesignTokens.fieldHorizontalPadding,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      iconAsset,
                      width: iconWidth,
                      height: iconHeight,
                    ),
                    const SizedBox(width: AuthDesignTokens.fieldIconGap),
                    Expanded(
                      child: TextFormField(
                        controller: controller,
                        validator: validator,
                        obscureText: obscureText,
                        keyboardType: keyboardType,
                        textInputAction: textInputAction,
                        style: const TextStyle(
                          color: AppColors.shadowBlue,
                          fontSize: AuthDesignTokens.fieldFontSize,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                        decoration: InputDecoration(
                          hintText: hint,
                          hintStyle: const TextStyle(
                            color: AppColors.shadowBlue,
                            fontSize: AuthDesignTokens.fieldFontSize,
                            fontWeight: FontWeight.w500,
                            height: 1,
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          errorStyle: const TextStyle(height: 0, fontSize: 0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (onVisibilityPressed != null)
                Positioned(
                  right: 16,
                  child: Semantics(
                    button: true,
                    label: obscureText ? 'Show password' : 'Hide password',
                    child: InkWell(
                      onTap: onVisibilityPressed,
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.all(1),
                        child: obscureText
                            ? SvgPicture.asset(
                                'assets/figma/auth/icon_visibility.svg',
                              )
                            : Icon(
                                Icons.visibility,
                                size: AuthDesignTokens.visibilityIconSize.width,
                                color: AppColors.shadowBlue,
                              ),
                      ),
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
