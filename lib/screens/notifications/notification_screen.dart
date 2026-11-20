import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../patients/widgets/patient_widgets.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  static const _notifications = [
    ('Bishoy Ashraf', '2 hours ago'),
    ('John Wahid', '4 hours ago'),
    ('Charle Joseph', '6 hours ago'),
    ('Bishoy Ashraf', '20 hours ago'),
    ('Bishoy Ashraf', '23 hours ago'),
  ];

  @override
  Widget build(BuildContext context) => PatientScaffold(
    showBack: true,
    showNotification: true,
    contentTop: 127,
    body: Column(
      children: [
        for (final notification in _notifications) ...[
          _FallNotification(name: notification.$1, time: notification.$2),
          const SizedBox(height: 16),
        ],
      ],
    ),
  );
}

class _FallNotification extends StatelessWidget {
  const _FallNotification({required this.name, required this.time});

  final String name;
  final String time;

  @override
  Widget build(BuildContext context) => Container(
    height: 83,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: const Color(0x33E34F5D),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      children: [
        SizedBox(
          width: 58,
          height: 58,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset('${patientAssetPath}screens/fall_ring.svg'),
              SvgPicture.asset(
                '${patientAssetPath}screens/fall_icon.svg',
                width: 40,
                height: 40,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fall detected',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Color(0xFFE34F5D),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF343434),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                time,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
