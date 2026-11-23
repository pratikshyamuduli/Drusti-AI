import 'services/language_settings.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'config/feature_flags.dart';
import 'firebase_options.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'screens/notification_setup_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/verify_email_screen.dart';
import 'services/app_settings.dart';
import 'theme/app_theme.dart';
import 'l10n/tr_text.dart' show LanguageScope;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AppSettings.instance.load();
  await LanguageSettings.instance.load();

  runApp(const DrustiAIApp());
}

class DrustiAIApp extends StatelessWidget {
  const DrustiAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppSettings.instance,
      builder: (context, _) {
        return MaterialApp(
          title: 'Drusti AI',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: AppSettings.instance.themeMode,
          builder: (context, child) => ListenableBuilder(
            listenable: LanguageSettings.instance,
            builder: (context, _) => LanguageScope(
              isOdia: LanguageSettings.instance.isOdia,
              child: child ?? const SizedBox.shrink(),
            ),
          ),
          home: const AppRoot(),
        );
      },
    );
  }
}

enum _Stage { splash, intro, gate }

/// Splash -> feature cards (while signed out) -> authentication gate.
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  _Stage _stage = _Stage.splash;
  bool _startWithSignUp = false;

  void _afterSplash() {
    // Show the feature cards on every fresh launch until the user signs in.
    final signedOut = FirebaseAuth.instance.currentUser == null;

    setState(() => _stage = signedOut ? _Stage.intro : _Stage.gate);
  }

  void _afterIntro() {
    setState(() {
      _startWithSignUp = true;
      _stage = _Stage.gate;
    });
  }

  void _backToIntro() {
    setState(() => _stage = _Stage.intro);
  }

  @override
  Widget build(BuildContext context) {
    final Widget child = switch (_stage) {
      _Stage.splash => SplashScreen(
        key: const ValueKey('splash'),
        onFinished: _afterSplash,
      ),
      _Stage.intro => OnboardingScreen(
        key: const ValueKey('intro'),
        onFinished: _afterIntro,
      ),
      _Stage.gate => AuthGate(
        key: const ValueKey('gate'),
        startWithSignUp: _startWithSignUp,
        onBackToIntro: _backToIntro,
      ),
    };

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: child,
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key, this.startWithSignUp = false, this.onBackToIntro});

  final bool startWithSignUp;
  final VoidCallback? onBackToIntro;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  // Once someone has signed in during this session, a later sign-out should
  // land on "Log in", not "Sign up".
  bool _signedInDuringSession = false;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.userChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(child: Text('Unable to load authentication state.')),
          );
        }

        final user = snapshot.data;

        if (user == null) {
          return AuthScreen(
            startInRegisterMode:
                widget.startWithSignUp && !_signedInDuringSession,
            onBackToIntro: widget.onBackToIntro,
          );
        }

        _signedInDuringSession = true;

        if (!user.emailVerified) {
          return const VerifyEmailScreen();
        }

        return _AuthenticatedArea(key: ValueKey(user.uid));
      },
    );
  }
}

class _AuthenticatedArea extends StatefulWidget {
  const _AuthenticatedArea({super.key});

  @override
  State<_AuthenticatedArea> createState() => _AuthenticatedAreaState();
}

class _AuthenticatedAreaState extends State<_AuthenticatedArea> {
  // Skip the notification setup screen in builds without the listener.
  bool _onboardingAcknowledged = !kNotificationProtectionEnabled;

  @override
  Widget build(BuildContext context) {
    if (!_onboardingAcknowledged) {
      return NotificationSetupScreen(
        onContinue: () {
          setState(() {
            _onboardingAcknowledged = true;
          });
        },
      );
    }

    return const HomeScreen();
  }
}
