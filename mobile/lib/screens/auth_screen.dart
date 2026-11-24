import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide Text;

import '../l10n/tr_text.dart';
import '../widgets/check_ui.dart' show LanguageToggleButton;

import '../theme/app_theme.dart';
import '../widgets/drusti_logo.dart';
import '../widgets/google_sign_in_button.dart';
import '../widgets/pill_arrow_button.dart';
import '../widgets/theme_mode_selector.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    this.startInRegisterMode = false,
    this.onBackToIntro,
  });

  /// True right after the feature cards, so the user lands on Sign up.
  final bool startInRegisterMode;

  /// When set, a back arrow returns to the feature cards.
  final VoidCallback? onBackToIntro;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late bool _isRegistering;
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _isRegistering = widget.startInRegisterMode;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return context.tr('Please enter your email address.');
    }

    if (!email.contains('@') || !email.contains('.')) {
      return context.tr('Please enter a valid email address.');
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return context.tr('Please enter your password.');
    }

    if (_isRegistering && value.length < 8) {
      return context.tr('Use at least 8 characters.');
    }

    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      if (_isRegistering) {
        final result = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);

        await result.user?.sendEmailVerification();

        if (!mounted) return;

        _showMessage(
          'Account created. Check your inbox for a verification email.',
        );
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      }

      // AuthGate in main.dart handles the next screen.
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      _showMessage(error.message ?? 'Authentication failed.');
    } catch (_) {
      if (!mounted) return;

      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();

    if (_validateEmail(email) != null) {
      _showMessage('Enter a valid email address first.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

      if (!mounted) return;

      _showMessage(
        'If the email is registered, you will receive password reset instructions.',
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      _showMessage(error.message ?? 'Could not send the reset email.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = AppPalette.of(context);

    return PopScope(
      // The system Back button returns to the feature cards when available.
      canPop: widget.onBackToIntro == null,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          widget.onBackToIntro?.call();
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Top bar: pinned to the top of the screen.
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    if (widget.onBackToIntro != null)
                      IconButton(
                        tooltip: context.tr('Back to features'),
                        onPressed: _isLoading ? null : widget.onBackToIntro,
                        icon: const Icon(Icons.arrow_back),
                      ),
                    const Spacer(),
                    const LanguageToggleButton(),
                    const ThemeToggleButton(),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 430),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Center(child: DrustiLogo(size: 112)),
                            const SizedBox(height: 8),
                            Text(
                              'Drusti AI',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: p.heading,
                              ),
                            ),
                            Text(
                              'Your digital eyes against fraud.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 24),
                            SegmentedButton<bool>(
                              showSelectedIcon: false,
                              expandedInsets: EdgeInsets.zero,
                              segments: const [
                                ButtonSegment(
                                  value: true,
                                  label: Text('Sign up'),
                                ),
                                ButtonSegment(
                                  value: false,
                                  label: Text('Log in'),
                                ),
                              ],
                              selected: {_isRegistering},
                              onSelectionChanged: _isLoading
                                  ? null
                                  : (values) {
                                      setState(() {
                                        _isRegistering = values.first;
                                        _formKey.currentState?.reset();
                                      });
                                    },
                            ),
                            const SizedBox(height: 24),
                            Text(
                              _isRegistering
                                  ? 'Create your account'
                                  : 'Welcome back',
                              style: theme.textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isRegistering
                                  ? 'Start checking links, QR codes and emails safely.'
                                  : 'Sign in to continue your safety checks.',
                              style: TextStyle(
                                fontSize: 16,
                                color: p.secondaryText,
                              ),
                            ),
                            const SizedBox(height: 20),
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              autofillHints: const [AutofillHints.email],
                              decoration: InputDecoration(
                                labelText: context.tr('Email address'),
                                prefixIcon: const Icon(Icons.email_outlined),
                              ),
                              validator: _validateEmail,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              autofillHints: [
                                _isRegistering
                                    ? AutofillHints.newPassword
                                    : AutofillHints.password,
                              ],
                              decoration: InputDecoration(
                                labelText: context.tr('Password'),
                                helperText: _isRegistering
                                    ? context.tr('At least 8 characters')
                                    : null,
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  tooltip: _obscurePassword
                                      ? context.tr('Show password')
                                      : context.tr('Hide password'),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: _validatePassword,
                            ),
                            const SizedBox(height: 20),
                            PillArrowButton(
                              label: _isLoading
                                  ? 'Please wait...'
                                  : _isRegistering
                                  ? 'Create account'
                                  : 'Sign in',
                              onPressed: _isLoading ? null : _submit,
                            ),
                            if (!_isRegistering) ...[
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: _isLoading ? null : _resetPassword,
                                child: const Text('Forgot password?'),
                              ),
                            ],
                            const SizedBox(height: 12),
                            const Row(
                              children: [
                                Expanded(child: Divider()),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                  child: Text('or'),
                                ),
                                Expanded(child: Divider()),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const GoogleSignInButton(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
