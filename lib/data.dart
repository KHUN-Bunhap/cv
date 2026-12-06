import 'package:material_ui/material_ui.dart';

/// All CV copy lives here so the layout code never has to change when the
/// content is updated.
class CvData {
  static const String name = 'Khun Bunhap';
  static const String headline = 'Telecommunications & Networks Engineering';
  static const String school = 'Institute of Technology of Cambodia';

  static const String summary =
      'Final-year Telecommunications & Networks Engineering student at the '
      'Institute of Technology of Cambodia with a focus on software. '
      'Experience spans IoT prototypes that stream readings to the cloud and '
      'cross-platform Flutter apps for Android and iOS. Comfortable moving '
      'between microcontrollers, network protocols and application code, and '
      'looking for an internship or junior role building systems end to end.';

  static const List<CvContact> contacts = [
    CvContact(
      icon: Icons.mail_outline_rounded,
      value: 'khunbunhap@gmail.com',
      url: 'mailto:khunbunhap@gmail.com',
    ),
    CvContact(
      icon: Icons.phone_outlined,
      value: '+855 89 996 989',
      url: 'tel:+85589996989',
    ),
    CvContact(
      icon: Icons.place_outlined,
      value: 'Preak Pra, Phnom Penh, Cambodia',
    ),
    CvContact(
      icon: Icons.code_rounded,
      value: 'github.com/KHUN-Bunhap',
      url: 'https://github.com/KHUN-Bunhap',
    ),
    CvContact(
      icon: Icons.send_outlined,
      value: 't.me/Khunbunhap',
      url: 'https://t.me/Khunbunhap',
    ),
  ];

  static const List<CvEntry> experience = [
    CvEntry(
      title: 'IoT Sensor Prototype',
      organization: 'Lab Innovation Project · ITC',
      period: 'Ongoing',
      bullets: [
        'Building a sensor prototype that sends readings to the cloud and can '
            'be controlled remotely.',
        'Implementing cloud connectivity over HTTP and MQTT on top of a '
            'wireless sensor network.',
        'Covering the full path from sensor integration to remote device '
            'control.',
      ],
    ),
    CvEntry(
      title: 'GTR Mobile App',
      organization: 'Flutter Developer Internship',
      bullets: [
        'Delivered the first testing release of the GTR student app, giving '
            'students quick access to their academic information.',
        'Developed the Android and iOS client in Flutter from a single '
            'codebase.',
        'Integrated Firebase for secure authentication and data storage.',
      ],
    ),
  ];

  static const List<CvEntry> education = [
    CvEntry(
      title: 'Telecommunications & Networks Engineering',
      organization: 'Institute of Technology of Cambodia',
      period: '2022 - Present',
      bullets: ['Fourth-year student (GTR).'],
    ),
    CvEntry(
      title: 'Baccalaureate',
      organization: 'The Westline School',
      period: '2020 - 2022',
    ),
  ];

  static const List<CvSkillGroup> skills = [
    CvSkillGroup('Programming', [
      'Dart',
      'Flutter',
      'C / C++',
      'Python',
      'Java',
      'Data structures',
    ]),
    CvSkillGroup('Networking', [
      'Network fundamentals',
      'Protocols & standards',
      'Wireless sensor networks',
    ]),
    CvSkillGroup('Hardware & IoT', ['Arduino', 'ESP32', 'Sensors', 'MQTT']),
    CvSkillGroup('Tools', ['Git', 'Firebase', 'MS Word', 'MS Excel']),
  ];

  static const List<String> softSkills = [
    'Problem solving',
    'Analytical thinking',
    'Time management',
    'Fast learner',
  ];
}

class CvContact {
  const CvContact({required this.icon, required this.value, this.url});

  final IconData icon;
  final String value;
  final String? url;

  bool get isLink => url != null;
}

class CvEntry {
  const CvEntry({
    required this.title,
    required this.organization,
    this.period,
    this.bullets = const [],
  });

  final String title;
  final String organization;
  final String? period;
  final List<String> bullets;
}

class CvSkillGroup {
  const CvSkillGroup(this.label, this.skills);

  final String label;
  final List<String> skills;
}
