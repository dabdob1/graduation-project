// ignore_for_file: use_key_in_widget_constructors

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../models/patient_profile.dart';
import '../../../theme/app_colors.dart';

const patientAssetPath = 'assets/figma/patients/';
const patientBlue = Color(0xFF1F6FB2);
const patientNavy = Color(0xFF0F2A47);
const patientMuted = Color(0xFF838383);
const patientPale = Color(0xFFCEE8F8);
const patientPageWidth = 327.0;

void openPatientListTab(BuildContext context) {
  final currentRoute = ModalRoute.of(context)?.settings.name;
  if (currentRoute == '/patients/list' || currentRoute == '/patients') return;
  Navigator.of(context).pushReplacementNamed('/patients/list');
}

class PatientScaffold extends StatelessWidget {
  const PatientScaffold({
    required this.body,
    this.showBack = false,
    this.showNotification = false,
    this.showCaregiverHeader = false,
    this.caregiverHeaderScale = 1,
    this.contentTop = 50,
    this.contentMaxWidth = patientPageWidth,
    this.bottomNavigationBar,
  });

  final Widget body;
  final bool showBack;
  final bool showNotification;
  final bool showCaregiverHeader;
  final double caregiverHeaderScale;
  final double contentTop;
  final double contentMaxWidth;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.onboardingBackground,
    bottomNavigationBar: bottomNavigationBar,
    body: LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            SizedBox(
              width: constraints.maxWidth,
              height: contentTop,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: OverflowBox(
                      alignment: Alignment.topLeft,
                      maxWidth: double.infinity,
                      maxHeight: double.infinity,
                      child: Transform.translate(
                        offset: Offset(
                          constraints.maxWidth * .25 + 58.25,
                          -132,
                        ),
                        child: const SizedBox(
                          width: 334.625,
                          height: 298.933,
                          child: TopDecoration(),
                        ),
                      ),
                    ),
                  ),
                  if (showCaregiverHeader)
                    Positioned(
                      left: 24,
                      top: 50 * caregiverHeaderScale,
                      width: math.min(
                        patientPageWidth,
                        math.max(0.0, constraints.maxWidth - 48),
                      ),
                      height: 50 * caregiverHeaderScale,
                      child: CaregiverHeader(scale: caregiverHeaderScale),
                    ),
                  if (showBack)
                    Positioned(
                      left: 34,
                      top: 63,
                      width: 14,
                      height: 24,
                      child: InkWell(
                        onTap: () => Navigator.maybePop(context),
                        child: Transform.rotate(
                          angle: math.pi,
                          child: SvgPicture.asset(
                            '${patientAssetPath}back_arrow.svg',
                            width: 14,
                            height: 24,
                          ),
                        ),
                      ),
                    ),
                  if (showNotification)
                    const Positioned(
                      right: 24,
                      top: 61,
                      width: 28,
                      height: 28,
                      child: NotificationIcon(),
                    ),
                ],
              ),
            ),
            LayoutBuilder(
              builder: (context, bodyConstraints) {
                final width = math.min(
                  contentMaxWidth,
                  math.max(0.0, bodyConstraints.maxWidth - 48),
                );
                return Center(
                  child: SizedBox(width: width, child: body),
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}

class TopDecoration extends StatelessWidget {
  const TopDecoration();

  @override
  Widget build(BuildContext context) => Center(
    child: Transform.rotate(
      angle: 117.81 * math.pi / 180,
      child: SvgPicture.asset(
        '${patientAssetPath}top_decoration.svg',
        width: 192,
        height: 277,
      ),
    ),
  );
}

class CaregiverHeader extends StatelessWidget {
  const CaregiverHeader({this.scale = 1});

  final double scale;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: patientPageWidth,
    height: 50 * scale,
    child: Row(
      children: [
        ClipOval(
          child: Image.asset(
            '${patientAssetPath}screens/caregiver_profile.png',
            width: 50 * scale,
            height: 50 * scale,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: 8 * scale),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'David Usama',
              style: TextStyle(
                color: patientBlue,
                fontSize: 15 * scale,
                fontWeight: FontWeight.w700,
                height: 1.1,
              ),
            ),
            Text(
              'Family caregiver',
              style: TextStyle(
                color: patientBlue,
                fontSize: 11 * scale,
                fontWeight: FontWeight.w500,
                height: 1.25,
              ),
            ),
          ],
        ),
        const Spacer(),
        SizedBox(
          width: 28 * scale,
          height: 28 * scale,
          child: const NotificationIcon(),
        ),
      ],
    ),
  );
}

class NotificationIcon extends StatelessWidget {
  const NotificationIcon();

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () {
      if (ModalRoute.of(context)?.settings.name != '/notifications') {
        Navigator.of(context).pushNamed('/notifications');
      }
    },
    child: SvgPicture.asset('${patientAssetPath}notification.svg'),
  );
}

class PatientBottomNavigation extends StatelessWidget {
  const PatientBottomNavigation({
    required this.onPatientTap,
    required this.onProfileTap,
    this.patientActive = false,
    this.profileActive = false,
    this.redCallButton = false,
    this.scale = 1,
    this.patientIcon = 'assets/figma/patients/wheelchair.svg',
    this.profileIcon = 'assets/figma/patients/user.svg',
    this.patientIconWidth,
    this.patientIconHeight,
    this.profileIconWidth,
    this.profileIconHeight,
    this.iconGap = 3,
  });

  final VoidCallback onPatientTap;
  final VoidCallback onProfileTap;
  final bool patientActive;
  final bool profileActive;
  final bool redCallButton;
  final double scale;
  final String patientIcon;
  final String profileIcon;
  final double? patientIconWidth;
  final double? patientIconHeight;
  final double? profileIconWidth;
  final double? profileIconHeight;
  final double iconGap;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 105 * scale,
    child: Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Positioned.fill(
          top: 30 * scale,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0x40FFFFFF),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              border: Border.all(color: const Color(0xFFE0EBF0)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x10000000),
                  blurRadius: 4,
                  offset: Offset(0, -1),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                NavItem(
                  label: 'Patient',
                  icon: patientIcon,
                  onTap: onPatientTap,
                  selected: patientActive,
                  scale: scale,
                  iconWidth: patientIconWidth,
                  iconHeight: patientIconHeight,
                  iconGap: iconGap,
                ),
                SizedBox(width: 60 * scale),
                NavItem(
                  label: 'Profile',
                  icon: profileIcon,
                  onTap: onProfileTap,
                  selected: profileActive,
                  scale: scale,
                  iconWidth: profileIconWidth,
                  iconHeight: profileIconHeight,
                  iconGap: iconGap,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          child: Container(
            width: 64 * scale,
            height: 64 * scale,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x33000000),
                  blurRadius: 4,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => launchUrl(Uri(scheme: 'tel', path: '123')),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset(
                    redCallButton
                        ? '${patientAssetPath}screens/profile_call_circle.svg'
                        : '${patientAssetPath}call_button_circle.svg',
                    width: (redCallButton ? 66.394 : 64) * scale,
                    height: (redCallButton ? 66.394 : 64) * scale,
                  ),
                  if (redCallButton)
                    Stack(
                      children: [
                        SvgPicture.asset(
                          '${patientAssetPath}screens/profile_call_icon.svg',
                          width: 20 * scale,
                          height: 20 * scale,
                        ),
                        Positioned(
                          left: 10 * scale,
                          top: 4 * scale,
                          width: 6 * scale,
                          height: 6 * scale,
                          child: SvgPicture.asset(
                            '${patientAssetPath}screens/profile_call_vector.svg',
                          ),
                        ),
                      ],
                    )
                  else
                    Stack(
                      children: [
                        SvgPicture.asset(
                          '${patientAssetPath}call_phone.svg',
                          width: 20 * scale,
                          height: 20 * scale,
                        ),
                        Positioned(
                          left: 10 * scale,
                          top: 4 * scale,
                          width: 6 * scale,
                          height: 6 * scale,
                          child: SvgPicture.asset(
                            '${patientAssetPath}call_vector.svg',
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class NavItem extends StatelessWidget {
  const NavItem({
    required this.label,
    required this.icon,
    required this.onTap,
    this.selected = false,
    this.scale = 1,
    this.iconWidth,
    this.iconHeight,
    this.iconGap = 3,
  });

  final String label;
  final String icon;
  final VoidCallback onTap;
  final bool selected;
  final double scale;
  final double? iconWidth;
  final double? iconHeight;
  final double iconGap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: SizedBox(
      width: 64 * scale,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            width: (iconWidth ?? 22) * scale,
            height: (iconHeight ?? 24) * scale,
          ),
          SizedBox(height: iconGap * scale),
          Text(
            label,
            style: TextStyle(
              color: patientBlue,
              fontSize: 14 * scale,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    ),
  );
}

class PageTitle extends StatelessWidget {
  const PageTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 84),
    child: Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: patientBlue,
            fontSize: 28,
            height: 1.2,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              subtitle,
              maxLines: 2,
              softWrap: false,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: patientMuted,
                fontSize: 14,
                height: 1.25,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class PatientTypeSelector extends StatelessWidget {
  const PatientTypeSelector({
    required this.newPatient,
    required this.onChanged,
  });

  final bool newPatient;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 35,
    child: Row(
      children: [
        Expanded(
          child: TypeTab(
            label: 'Existing Patient',
            active: !newPatient,
            onTap: () => onChanged(false),
            left: true,
          ),
        ),
        Expanded(
          child: TypeTab(
            label: 'New Patient',
            active: newPatient,
            onTap: () => onChanged(true),
            left: false,
          ),
        ),
      ],
    ),
  );
}

class TypeTab extends StatelessWidget {
  const TypeTab({
    required this.label,
    required this.active,
    required this.onTap,
    required this.left,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final bool left;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      height: 35,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? patientBlue : Colors.transparent,
        border: Border.all(color: patientBlue),
        borderRadius: BorderRadius.horizontal(
          left: left ? const Radius.circular(10) : Radius.zero,
          right: left ? Radius.zero : const Radius.circular(10),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : patientBlue,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Text(
      label,
      style: const TextStyle(
        color: patientBlue,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1,
      ),
    ),
  );
}

class OutlinedInput extends StatelessWidget {
  const OutlinedInput({
    required this.icon,
    required this.hint,
    required this.controller,
    required this.validator,
  });

  final String icon;
  final String hint;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 50,
    child: TextFormField(
      controller: controller,
      validator: validator,
      style: const TextStyle(color: patientBlue, fontSize: 14),
      decoration: patientInputDecoration(hint, icon: icon),
    ),
  );
}

class DetailField extends StatelessWidget {
  const DetailField({
    required this.label,
    required this.hint,
    required this.icon,
    this.controller,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    this.child,
    this.flipIconHorizontally = false,
  });

  final String label;
  final String hint;
  final String icon;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? child;
  final bool flipIconHorizontally;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      FieldLabel(label),
      const SizedBox(height: 12),
      SizedBox(
        height: 50,
        child:
            child ??
            TextFormField(
              controller: controller,
              validator: validator,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              style: const TextStyle(
                color: patientBlue,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              decoration: patientInputDecoration(
                hint,
                icon: icon,
                flipIconHorizontally: flipIconHorizontally,
              ),
            ),
      ),
    ],
  );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 43,
    child: FilledButton(
      onPressed: onPressed,
      style: patientButtonStyle(),
      child: Text(label),
    ),
  );
}

ButtonStyle patientButtonStyle() => FilledButton.styleFrom(
  backgroundColor: patientBlue,
  foregroundColor: Colors.white,
  textStyle: const TextStyle(
    fontFamily: 'Nunito',
    fontSize: 16,
    height: 1,
    fontWeight: FontWeight.w700,
  ),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  padding: const EdgeInsets.all(8),
);

String? patientRequired(String? value) =>
    value == null || value.trim().isEmpty ? 'This field is required' : null;

Future<void> openPatientLocation(BuildContext context, String address) async {
  final query = address.trim();
  if (query.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Patient address is not available.')),
    );
    return;
  }

  final mapsUri = Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': query,
  });
  final opened = await launchUrl(mapsUri, mode: LaunchMode.externalApplication);
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open Google Maps.')),
    );
  }
}

InputDecoration patientInputDecoration(
  String hint, {
  String? icon,
  bool flipIconHorizontally = false,
}) => InputDecoration(
  hintText: hint,
  hintStyle: const TextStyle(
    color: patientBlue,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  ),
  filled: true,
  fillColor: Colors.white,
  prefixIcon: icon == null
      ? null
      : Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Transform.flip(
            flipX: flipIconHorizontally,
            child: SvgPicture.asset(icon, width: 20, height: 20),
          ),
        ),
  prefixIconConstraints: const BoxConstraints(minWidth: 48, minHeight: 20),
  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: patientBlue),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: patientBlue),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: patientBlue, width: 1.2),
  ),
  errorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Colors.red),
  ),
  focusedErrorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Colors.red),
  ),
);

InputDecoration patientDropdownDecoration(String hint, String icon) =>
    patientInputDecoration(
      hint,
      icon: icon,
    ).copyWith(contentPadding: const EdgeInsets.symmetric(vertical: 12));

class OrDivider extends StatelessWidget {
  const OrDivider();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: SvgPicture.asset(
          '${patientAssetPath}divider_line_1.svg',
          height: 1,
          fit: BoxFit.fill,
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          'Or',
          style: TextStyle(color: Color(0xFF5C5C5C), fontSize: 14),
        ),
      ),
      Expanded(
        child: SvgPicture.asset(
          '${patientAssetPath}divider_line_2.svg',
          height: 1,
          fit: BoxFit.fill,
        ),
      ),
    ],
  );
}

class PatientListCard extends StatelessWidget {
  const PatientListCard({this.patient});
  final PatientProfile? patient;

  @override
  Widget build(BuildContext context) => Container(
    width: patientPageWidth,
    height: 184,
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      color: const Color(0xE6FFFFFF),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => Navigator.pushNamed(
              context,
              '/patients/record',
              arguments: patient,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  ClipOval(
                    child: Image.asset(
                      patient?.avatarAsset ??
                          '${patientAssetPath}patient_avatar.png',
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          patient?.fullName ?? 'Bishoy Ashraf',
                          style: const TextStyle(
                            color: patientBlue,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Age : ${patient?.age ?? '72'}    ${patient?.gender ?? 'Male'}',
                          style: const TextStyle(
                            color: Color(0xB5353535),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                    height: 14,
                    child: ArrowIcon(asset: 'list_arrow_small.svg'),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: PatientAction(
                  label: 'Live Camera',
                  icon: '${patientAssetPath}camera.svg',
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: PatientAction(
                  label: 'Location',
                  icon: '${patientAssetPath}location.svg',
                  onTap: () => openPatientLocation(
                    context,
                    patient?.address ?? 'Villa 27 - El-Shrouk city - Cairo',
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 36,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: patientPale,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => Navigator.pushNamed(
                context,
                '/patients/record',
                arguments: patient,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'View Patient Details',
                    style: TextStyle(
                      color: Color(0xFF00669C),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    width: 5,
                    height: 10,
                    child: ArrowIcon(asset: 'list_arrow_tiny.svg'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class PatientAction extends StatelessWidget {
  const PatientAction({required this.label, required this.icon, this.onTap});
  final String label;
  final String icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: patientPale,
    borderRadius: BorderRadius.circular(10),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 36,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon,
              width: label == 'Live Camera' ? 19 : 12,
              height: label == 'Live Camera' ? 14 : 16,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                style: const TextStyle(
                  color: Color(0xFF00669C),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class ArrowIcon extends StatelessWidget {
  const ArrowIcon({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.asset('$patientAssetPath$asset');
}
