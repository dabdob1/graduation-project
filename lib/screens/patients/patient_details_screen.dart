import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import '../../controllers/patient_flow_controller.dart';
import '../../models/patient_profile.dart';
import 'widgets/patient_widgets.dart';

class PatientDetailsFormPage extends StatefulWidget {
  const PatientDetailsFormPage({super.key});

  @override
  State<PatientDetailsFormPage> createState() => _PatientDetailsFormPageState();
}

class _PatientDetailsFormPageState extends State<PatientDetailsFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _age = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _notes = TextEditingController();
  final _imagePicker = ImagePicker();
  Uint8List? _photoBytes;
  String? _gender;

  Future<void> _pickPhoto() async {
    final image = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image == null || !mounted) return;
    final bytes = await image.readAsBytes();
    if (!mounted) return;
    setState(() => _photoBytes = bytes);
  }

  @override
  void dispose() {
    _name.dispose();
    _age.dispose();
    _phone.dispose();
    _address.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    patientFlowController.addPatient(
      PatientProfile(
        fullName: _name.text.trim(),
        gender: _gender ?? '',
        age: _age.text.trim(),
        phoneNumber: _phone.text.trim(),
        address: _address.text.trim(),
        medicalNotes: _notes.text.trim(),
      ),
    );
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/patients/list',
      (route) => route.settings.name == '/patients',
    );
  }

  @override
  Widget build(BuildContext context) => PatientScaffold(
    showBack: true,
    showNotification: true,
    contentTop: 108,
    body: SizedBox(
      width: patientPageWidth,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const PageTitle(
              title: 'Add Patient',
              subtitle:
                  "Please provide the patient's basic and medical\ndetails to create their profile.",
            ),
            const SizedBox(height: 24),
            InkWell(
              onTap: _pickPhoto,
              child: Column(
                children: [
                  _photoBytes == null
                      ? SvgPicture.asset(
                          '${patientAssetPath}avatar_filled.svg',
                          width: 71,
                          height: 70,
                        )
                      : ClipOval(
                          child: Image.memory(
                            _photoBytes!,
                            width: 71,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                  const SizedBox(height: 8),
                  const Text(
                    'Upload Photo',
                    style: TextStyle(
                      color: patientBlue,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Tap to add a photo',
                    style: TextStyle(
                      color: patientMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            DetailField(
              label: 'Full Name',
              hint: 'Enter Patient full name',
              icon: '${patientAssetPath}patient_id_user.svg',
              controller: _name,
              validator: patientRequired,
            ),
            const SizedBox(height: 16),
            DetailField(
              label: 'Gender',
              hint: 'Enter Patient gender',
              icon: '${patientAssetPath}gender.svg',
              child: DropdownButtonFormField<String>(
                initialValue: _gender,
                isExpanded: true,
                dropdownColor: const Color(0xFFF1F9FD),
                borderRadius: BorderRadius.circular(12),
                elevation: 8,
                menuMaxHeight: 120,
                itemHeight: 52,
                hint: const Text(
                  'Enter Patient gender',
                  style: TextStyle(
                    color: patientBlue,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                decoration: patientDropdownDecoration(
                  'Enter Patient gender',
                  '${patientAssetPath}gender.svg',
                ),
                style: const TextStyle(
                  color: patientBlue,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                icon: Transform.rotate(
                  angle: math.pi / 2,
                  child: SizedBox(
                    key: const ValueKey('gender-dropdown-arrow'),
                    width: 14,
                    height: 14,
                    child: Center(
                      child: SvgPicture.asset(
                        '${patientAssetPath}back_arrow.svg',
                        width: 7,
                        height: 10,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Female',
                    child: _GenderMenuOption('Female'),
                  ),
                  DropdownMenuItem(
                    value: 'Male',
                    child: _GenderMenuOption('Male'),
                  ),
                ],
                onChanged: (value) => setState(() => _gender = value),
                validator: (value) =>
                    value == null ? 'Please select a gender' : null,
              ),
            ),
            const SizedBox(height: 16),
            DetailField(
              label: 'Age',
              hint: 'Enter Patient age',
              icon: '${patientAssetPath}age.svg',
              controller: _age,
              validator: patientRequired,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            const SizedBox(height: 16),
            DetailField(
              label: 'Phone Number',
              hint: 'Enter Patient phone number',
              icon: '${patientAssetPath}phone.svg',
              flipIconHorizontally: true,
              controller: _phone,
              validator: patientRequired,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            DetailField(
              label: 'Address',
              hint: 'Enter Patient address',
              icon: '${patientAssetPath}home.svg',
              controller: _address,
              validator: patientRequired,
            ),
            const SizedBox(height: 16),
            const FieldLabel('Medical Notes'),
            const SizedBox(height: 12),
            SizedBox(
              height: 107,
              child: TextFormField(
                controller: _notes,
                maxLines: 4,
                decoration:
                    patientInputDecoration(
                      'Enter Patient medical notes ( Optional )',
                    ).copyWith(
                      contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    ),
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Add', onPressed: _save),
          ],
        ),
      ),
    ),
  );
}

class _GenderMenuOption extends StatelessWidget {
  const _GenderMenuOption(this.label);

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
      ),
    ),
  );
}
