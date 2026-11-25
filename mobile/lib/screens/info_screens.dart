import 'package:flutter/material.dart' hide Text;
import 'package:flutter/material.dart' as m show Text;

import 'dart:ui' show ImageFilter;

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
    'Turn on Temporary domain matching in Settings to spot the same website across your link and QR checks.',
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

// ------------------------------------------------------------
// Features explained
// ------------------------------------------------------------

class _Feature {
  const _Feature({
    required this.icon,
    required this.badge,
    required this.title,
    required this.what,
    required this.example,
    required this.flow,
    this.noteTitle,
    this.note,
  });

  final IconData icon;
  final IconData badge;
  final String title;
  final String what;
  final String example;
  final List<(IconData, String)> flow;
  final String? noteTitle;
  final String? note;
}

class FeatureGuideScreen extends StatelessWidget {
  const FeatureGuideScreen({super.key});

  static const _features = <_Feature>[
    _Feature(
      icon: Icons.link,
      badge: Icons.search,
      title: 'Link check',
      what:
          'Paste a website address and Drusti AI looks at how the address is '
          'built to find warning signs. It never opens the website for you.',
      example:
          'A message says "Your account is blocked. Click this link to fix '
          'it." Paste that link here before you tap it.',
      flow: [
        (Icons.content_paste, 'Paste link'),
        (Icons.fact_check_outlined, 'We check'),
        (Icons.flag_outlined, 'See result'),
      ],
    ),
    _Feature(
      icon: Icons.qr_code_scanner,
      badge: Icons.visibility_outlined,
      title: 'QR scan',
      what:
          'Scan a QR code and see what is inside it first. No website opens '
          'on its own, so you stay in control. You can also pick a QR picture '
          'from your gallery and use the torch in the dark.',
      example:
          'A QR sticker on a shop counter looks suspicious. Scan it here to '
          'see the real link before you decide anything.',
      flow: [
        (Icons.qr_code_scanner, 'Scan'),
        (Icons.visibility_outlined, 'See inside'),
        (Icons.thumbs_up_down_outlined, 'You decide'),
      ],
    ),
    _Feature(
      icon: Icons.mail_outline,
      badge: Icons.search,
      title: 'Email check',
      what:
          'Paste the email text, and the sender if you know it. Drusti AI '
          'looks for scam signs like false urgency, requests for passwords or '
          'risky links. Remove passwords and OTPs before pasting.',
      example:
          'An email says "You won a prize! Send your bank details to claim '
          'it." Paste it here and see why it is risky.',
      flow: [
        (Icons.content_paste, 'Paste email'),
        (Icons.fact_check_outlined, 'We check'),
        (Icons.list_alt_outlined, 'See reasons'),
      ],
    ),
    _Feature(
      icon: Icons.sms_outlined,
      badge: Icons.search,
      title: 'SMS check',
      what:
          'Paste an SMS you received. Drusti AI looks for scam signs and '
          'tells you what to do next. It only checks the text you paste. It '
          'does not read your messages by itself.',
      example:
          'An SMS says "Your KYC expires today. Call this number now." Paste '
          'it here before you call anyone.',
      flow: [
        (Icons.content_paste, 'Paste SMS'),
        (Icons.fact_check_outlined, 'We check'),
        (Icons.list_alt_outlined, 'See reasons'),
      ],
    ),
    _Feature(
      icon: Icons.history_outlined,
      badge: Icons.link,
      title: 'Domain matching',
      what:
          'Only if you allow it, Drusti AI remembers website names for a '
          'short time while the app is open. Only the name is kept, never '
          'your messages. If the same website shows up in a link and a QR '
          'code, we tell you. It is off by default.',
      example:
          'You check a link, and later scan a QR code that leads to the same '
          'website. The app points out that it has seen it before.',
      flow: [
        (Icons.link, 'A link'),
        (Icons.qr_code_2, 'A QR code'),
        (Icons.compare_arrows, 'Same site?'),
      ],
    ),
    _Feature(
      icon: Icons.verified_user_outlined,
      badge: Icons.check,
      title: 'Official sources',
      what:
          'A list of real government and bank websites and helplines. Use it '
          'to check things yourself instead of trusting a message. You can '
          'also report fraud on the 1930 helpline.',
      example:
          'A message says it is from your bank. Do not tap its link. Open the '
          'official website from this list and check there.',
      flow: [
        (Icons.sms_outlined, 'A message'),
        (Icons.account_balance_outlined, 'Official site'),
        (Icons.verified_outlined, 'You verify'),
      ],
    ),
    _Feature(
      icon: Icons.flag_outlined,
      badge: Icons.edit_outlined,
      title: 'Report a mistake',
      what:
          'Tell the team if Drusti AI gave a wrong result or missed a scam. '
          'The app opens an email for you to read and send. Nothing is sent '
          'until you press send.',
      example:
          'A real message was marked as risky. Report it so the team can '
          'make the app better.',
      flow: [
        (Icons.list_alt_outlined, 'Choose a type'),
        (Icons.edit_outlined, 'Add details'),
        (Icons.send_outlined, 'Send email'),
      ],
    ),
    _Feature(
      icon: Icons.notifications_active_outlined,
      badge: Icons.shield_outlined,
      title: 'SMS notification protection',
      what:
          'In special builds of the app, Drusti AI can look at the '
          'notification of a new SMS and warn you if it looks like a scam, '
          'without you pasting anything.',
      example:
          'A new SMS arrives saying "Your account will be blocked. Click '
          'here." You get a warning straight away.',
      flow: [
        (Icons.sms_outlined, 'SMS arrives'),
        (Icons.fact_check_outlined, 'We check'),
        (Icons.warning_amber_rounded, 'Warning shown'),
      ],
      noteTitle: "Why can't I see it in the app?",
      note:
          'This feature is not part of the app you installed. Reading '
          'notifications needs a special permission on your phone, so we keep '
          'it out of the regular app. It is only in special builds. This way '
          'the app you use asks for fewer permissions and your messages stay '
          'private.\n\n'
          'For now, copy the SMS and paste it in the SMS tab. Drusti AI only '
          'checks what you paste.',
    ),
  ];

  void _open(BuildContext context, _Feature feature) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.25),
      builder: (_) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: _FeatureDialog(feature: feature),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPage(
      icon: Icons.explore_outlined,
      title: 'Explore features',
      subtitle: 'Tap a card to see how it works.',
      children: [
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 4 / 3,
          children: [
            for (final feature in _features)
              _FeatureCard(
                feature: feature,
                onTap: () => _open(context, feature),
              ),
          ],
        ),
      ],
    );
  }
}

/// Minimal illustration: soft circle, main icon and a small badge.
class _FeatureArt extends StatelessWidget {
  const _FeatureArt({required this.icon, required this.badge, this.size = 50});

  final IconData icon;
  final IconData badge;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: size * 0.82,
              height: size * 0.82,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.secondaryButton,
                border: Border.all(color: p.accent.withValues(alpha: 0.35)),
              ),
              child: Icon(icon, size: size * 0.42, color: p.accent),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.36,
              height: size * 0.36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.primaryButton,
                border: Border.all(color: p.card, width: 2),
              ),
              child: Icon(badge, size: size * 0.2, color: p.onPrimaryButton),
            ),
          ),
          Positioned(
            left: size * 0.04,
            top: size * 0.06,
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: p.accent.withValues(alpha: 0.35),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature, required this.onTap});

  final _Feature feature;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Material(
      color: p.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: p.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _FeatureArt(icon: feature.icon, badge: feature.badge),
              const SizedBox(height: 6),
              m.Text(
                context.tr(feature.title),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                  color: p.heading,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureDialog extends StatelessWidget {
  const _FeatureDialog({required this.feature});

  final _Feature feature;

  Widget _label(BuildContext context, String text) {
    final p = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: m.Text(
        context.tr(text).toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
          color: p.secondaryText,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final f = feature;
    const amber = Color(0xFFF59E0B);
    final body = TextStyle(fontSize: 15, height: 1.45, color: p.heading);

    return Dialog(
      backgroundColor: p.card,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.82,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 8, 0),
              child: Row(
                children: [
                  _FeatureArt(icon: f.icon, badge: f.badge, size: 56),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      f.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 21,
                        height: 1.15,
                        fontWeight: FontWeight.w900,
                        color: p.heading,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close_rounded, color: p.secondaryText),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label(context, 'What it does'),
                    Text(f.what, style: body),
                    const SizedBox(height: 16),
                    _label(context, 'Example'),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: p.secondaryButton.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: p.accent.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.lightbulb_outline,
                            size: 22,
                            color: p.accent,
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(f.example, style: body)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _label(context, 'How it works'),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: p.secondaryButton.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var i = 0; i < f.flow.length; i++) ...[
                            if (i > 0)
                              Padding(
                                padding: const EdgeInsets.only(top: 14),
                                child: Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 18,
                                  color: p.secondaryText,
                                ),
                              ),
                            Expanded(
                              child: Column(
                                children: [
                                  Container(
                                    width: 46,
                                    height: 46,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: p.card,
                                      border: Border.all(
                                        color: p.accent.withValues(alpha: 0.35),
                                      ),
                                    ),
                                    child: Icon(
                                      f.flow[i].$1,
                                      size: 22,
                                      color: p.accent,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  m.Text(
                                    context.tr(f.flow[i].$2),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    style: TextStyle(
                                      fontSize: 12,
                                      height: 1.2,
                                      fontWeight: FontWeight.w700,
                                      color: p.heading,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (f.note != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: amber.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: amber.withValues(alpha: 0.55),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.help_outline,
                                  color: amber,
                                  size: 22,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    f.noteTitle ?? '',
                                    style: body.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            for (final para in f.note!.split('\n\n'))
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(para, style: body),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Got it'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
