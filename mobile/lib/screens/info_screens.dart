import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';
import '../theme/app_theme.dart';
import '../widgets/check_ui.dart';

class HelpGuideScreen extends StatelessWidget {
  const HelpGuideScreen({super.key});

  static const _steps = [
    'Sign in with a verified email account.',
    'Paste a suspicious link in the box on Home, or use the Link tab.',
    'Start a QR scan yourself and review what is inside.',
    'Paste an email or SMS message in its tab to check it.',
    'Read the reasons and limitations carefully.',
    'Verify claims through official channels. Do not share OTPs or payment PINs.',
    'SMS notification monitoring is optional and is not in every build. See the note on Home.',
  ];

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return SubPage(
      icon: Icons.help_outline,
      title: 'Help and user guide',
      subtitle: 'Simple steps to stay safe with Drusti AI.',
      children: [
        for (var i = 0; i < _steps.length; i++)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: p.secondaryButton,
                  border: Border.all(color: p.accent.withValues(alpha: 0.35)),
                ),
                child: Text(
                  '${i + 1}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: p.accent,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    _steps[i],
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: p.heading,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static const _items = [
    [
      'Notification access',
      'Only in builds with SMS notification protection. Drusti AI may read notifications from a supported SMS app after you grant permission. It does not read your full SMS inbox or decrypt WhatsApp.',
    ],
    ['Camera', 'Used only for QR scanning that you start.'],
    [
      'Online analysis',
      'Text or URLs are sent to the secure backend only when you tap analyze.',
    ],
    ['Permissions', 'You can revoke them anytime in Android Settings.'],
    [
      'Notification previews',
      'Android may hide them, so full analysis is not guaranteed.',
    ],
  ];

  static const _icons = [
    Icons.notifications_outlined,
    Icons.photo_camera_outlined,
    Icons.cloud_outlined,
    Icons.tune,
    Icons.visibility_off_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    final normal = TextStyle(
      fontSize: 15,
      height: 1.4,
      fontWeight: FontWeight.w400,
      color: p.heading,
    );
    final bold = normal.copyWith(fontWeight: FontWeight.w800);

    return SubPage(
      icon: Icons.lock_outline,
      title: 'Privacy and permissions',
      subtitle: 'Camera, notifications and online analysis',
      gap: 22,
      children: [
        for (var i = 0; i < _items.length; i++)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: p.secondaryButton,
                ),
                child: Icon(_icons[i], size: 17, color: p.accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.zero,
                  child: RichText(
                    text: TextSpan(
                      style: normal,
                      children: [
                        TextSpan(
                          text: '${context.tr(_items[i][0])}: ',
                          style: bold,
                        ),
                        TextSpan(text: context.tr(_items[i][1]), style: normal),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // name, role, short contribution, role icon
  static const _team = [
    [
      'Pratikshya Muduli',
      'Team Lead & Frontend Developer',
      'Built the Flutter app, Firebase sign-in, QR scanning screen and frontend testing.',
    ],
    [
      'Srusti Swarupa Mohapatra',
      'Backend Developer',
      'Built the FastAPI backend, sign-in checks, API security, AI integration and the official verification directory.',
    ],
    [
      'Shakti Saranjana Pradhan',
      'SMS AI & Localization Developer',
      'Built SMS and email detection, scam-pattern rules, Odia risk guidance and model testing.',
    ],
    [
      'Debashree Behera',
      'URL Detection & XAI Developer',
      'Built URL detection, lookalike-domain checks, explanations for results and regression testing.',
    ],
  ];

  static const _icons = [
    Icons.phone_android,
    Icons.dns_outlined,
    Icons.translate,
    Icons.travel_explore,
  ];

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return SubPage(
      icon: Icons.visibility_outlined,
      title: 'About Drusti AI',
      subtitle: 'Your digital eyes against fraud.',
      gap: 6,
      headerGap: 12,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Drusti AI helps you check suspicious SMS messages, links, QR '
              'codes and emails. It explains why something may be a scam and '
              'suggests safe next steps. It guides safer decisions but cannot '
              'catch every scam.',
              style: TextStyle(fontSize: 15, height: 1.4, color: p.heading),
            ),
            const SizedBox(height: 10),
            Text(
              'It is meant to guide safer decisions. It cannot promise to '
              'catch every scam.',
              style: TextStyle(
                fontSize: 15,
                height: 1.45,
                color: p.secondaryText,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 2, bottom: 8),
                child: Text(
                  'Meet the Team',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: p.heading,
                  ),
                ),
              ),
              SoftCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Column(
                  children: [
                    for (var i = 0; i < _team.length; i++) ...[
                      if (i > 0) Divider(height: 1, color: p.border),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: p.secondaryButton,
                              ),
                              child: Icon(_icons[i], size: 22, color: p.accent),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _team[i][0],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: p.heading,
                                    ),
                                  ),
                                  Text(
                                    _team[i][1],
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: p.accent,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _team[i][2],
                                    style: TextStyle(
                                      fontSize: 13,
                                      height: 1.35,
                                      color: p.secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
