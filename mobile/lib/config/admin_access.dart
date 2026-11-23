import 'package:firebase_auth/firebase_auth.dart';

/// Accounts that may see the admin tools in Settings.
///
/// This only hides buttons in the app. It is NOT a security boundary.
const Set<String> kAdminEmails = {'drustiai.app@gmail.com'};

bool isAdminUser([User? user]) {
  final current = user ?? FirebaseAuth.instance.currentUser;
  final email = current?.email?.trim().toLowerCase();

  if (current == null || email == null || !current.emailVerified) {
    return false;
  }

  return kAdminEmails.contains(email);
}
