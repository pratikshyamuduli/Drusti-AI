import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';

import 'package:google_sign_in/google_sign_in.dart';

import '../services/google_auth_service.dart';

class GoogleSignInButton extends StatefulWidget {
  const GoogleSignInButton({super.key, this.onSignedIn});

  final VoidCallback? onSignedIn;

  @override
  State<GoogleSignInButton> createState() => _GoogleSignInButtonState();
}

class _GoogleSignInButtonState extends State<GoogleSignInButton> {
  bool _loading = false;

  Future<void> _handleSignIn() async {
    if (_loading) return;

    setState(() => _loading = true);

    try {
      await GoogleAuthService.instance.signInWithGoogle();

      if (!mounted) return;

      widget.onSignedIn?.call();
    } on GoogleSignInException catch (error) {
      if (!mounted) return;

      if (error.code == GoogleSignInExceptionCode.canceled) {
        return;
      }

      _showError(error.description ?? 'Google Sign-In was unsuccessful.');
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      _showError(error.message ?? 'Firebase authentication failed.');
    } catch (error) {
      if (!mounted) return;

      _showError('Unable to sign in: $error');
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: _loading ? null : _handleSignIn,
        icon: _loading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Image.asset(
                'assets/images/google_logo.png',
                width: 20,
                height: 20,
                semanticLabel: 'Google logo',
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.account_circle_outlined),
              ),
        label: Text(_loading ? 'Signing in...' : 'Continue with Google'),
      ),
    );
  }
}
