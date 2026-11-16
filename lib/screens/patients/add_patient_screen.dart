import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../controllers/patient_flow_controller.dart';
import '../../models/patient_profile.dart';
import 'qr_scanner_page.dart';
import 'widgets/patient_widgets.dart';

class AddPatientPage extends StatefulWidget {
  const AddPatientPage({this.startNew = false, super.key});

  final bool startNew;

  @override
  State<AddPatientPage> createState() => _AddPatientPageState();
}

class _AddPatientPageState extends State<AddPatientPage> {
  late bool _newPatient;
  final _idController = TextEditingController();
  final _ipController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _newPatient = widget.startNew;
  }

  @override
  void dispose() {
    _idController.dispose();
    _ipController.dispose();
    super.dispose();
  }

  void _continue() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_newPatient) {
      Navigator.pushNamed(context, '/patients/details');
    } else {
      patientFlowController.addPatient(
        PatientProfile(
          fullName: 'Bishoy Ashraf',
          gender: 'Male',
          age: '72',
          phoneNumber: '',
          address: '',
        ),
      );
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/patients/list',
        (route) => route.settings.name == '/patients',
      );
    }
  }

  Future<void> _scanQrCode() async {
    final value = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(builder: (_) => const QrScannerPage()),
    );
    if (!mounted || value == null) return;
    setState(() => _ipController.text = value);
  }

  @override
  Widget build(BuildContext context) => PatientScaffold(
    showBack: true,
    showNotification: true,
    contentTop: 108,
    body: SizedBox(
      width: patientPageWidth,
      child: Column(
        children: [
          const PageTitle(
            title: 'Add Patient',
            subtitle:
                'Connect to an existing patient or create a new\npatient profile to start keeping your loved ones safe.',
          ),
          const SizedBox(height: 24),
          PatientTypeSelector(
            newPatient: _newPatient,
            onChanged: (value) => setState(() => _newPatient = value),
          ),
          const SizedBox(height: 24),
          Form(
            key: _formKey,
            child: _newPatient
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const FieldLabel('Camera IP address'),
                      const SizedBox(height: 12),
                      OutlinedInput(
                        icon: '${patientAssetPath}new_camera.svg',
                        hint: 'Enter Camera IP address',
                        controller: _ipController,
                        validator: patientRequired,
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(label: 'Next', onPressed: _continue),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const FieldLabel('Patient ID'),
                      const SizedBox(height: 12),
                      OutlinedInput(
                        icon: '${patientAssetPath}patient_id_user.svg',
                        hint: 'Enter Patient ID',
                        controller: _idController,
                        validator: patientRequired,
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(label: 'Add', onPressed: _continue),
                    ],
                  ),
          ),
          if (_newPatient) ...[
            const SizedBox(height: 38),
            const OrDivider(),
            const SizedBox(height: 32),
            SvgPicture.asset(
              '${patientAssetPath}qr_scan.svg',
              width: 48,
              height: 48,
            ),
            const SizedBox(height: 8),
            const Text(
              'Scan QR Code',
              style: TextStyle(
                color: patientBlue,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Scan the QR code on your camera to connect it automatically',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: patientMuted,
                fontSize: 12,
                height: 1.25,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Scan QR Code',
              onPressed: _scanQrCode,
            ),
          ],
        ],
      ),
    ),
  );
}
