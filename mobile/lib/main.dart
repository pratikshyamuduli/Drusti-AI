import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'screens/notification_setup_screen.dart';
import 'screens/verify_email_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const DrustiAIApp());
}

class DrustiAIApp extends StatelessWidget {
  const DrustiAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drusti AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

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
          return const AuthScreen();
        }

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
  bool _onboardingAcknowledged = false;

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
