import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  bool _loading = false;

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _checkVerification() async {
    setState(() => _loading = true);

    try {
      await FirebaseAuth.instance.currentUser?.reload();

      if (!mounted) return;

      final verified =
          FirebaseAuth.instance.currentUser?.emailVerified ?? false;

      if (verified) {
        _message('Email verified successfully!');
        // AuthGate will update through Firebase userChanges().
      } else {
        _message('Your email is not verified yet. Check your inbox.');
      }
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      _message(error.message ?? 'Could not check verification.');
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _resendEmail() async {
    setState(() => _loading = true);

    try {
      await FirebaseAuth.instance.currentUser?.sendEmailVerification();

      if (!mounted) return;

      _message('Verification email sent. Check your inbox.');
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      _message(error.message ?? 'Could not resend the email.');
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Verify your email')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.mark_email_unread_outlined, size: 72),
                  const SizedBox(height: 20),
                  Text(
                    'Check your inbox',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${context.tr('We sent a verification link to')} '
                    '${user?.email ?? context.tr('your email address')}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _loading ? null : _checkVerification,
                    child: const Text("I've verified my email"),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: _loading ? null : _resendEmail,
                    child: const Text('Resend verification email'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _loading
                        ? null
                        : () => FirebaseAuth.instance.signOut(),
                    child: const Text('Sign out / use another account'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
