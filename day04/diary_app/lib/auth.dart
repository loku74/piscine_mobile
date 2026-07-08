import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:flutter/foundation.dart' show kIsWeb;

final supabase = Supabase.instance.client;
final googleSignInInstance = GoogleSignIn.instance;

Future<void> signOut() async {
  await supabase.auth.signOut();
}

Future<void> initGoogleOAuth() async {
  const iosClientId =
      '883799860879-v9mj00v21fvrrr85kkv58kc7ntmmfe6s.apps.googleusercontent.com';
  const webId =
      '883799860879-cr93tbntut2lhc97b5ngjeo34vgq1iku.apps.googleusercontent.com';

  await googleSignInInstance
      .initialize(clientId: iosClientId, serverClientId: webId)
      .then((_) {
        print("Google OAuth initialized");
      });
}

Future<void> signInWithGithub() async {
  await supabase.auth.signInWithOAuth(
    OAuthProvider.github,
    redirectTo: kIsWeb ? null : "app.diary://login-callback",
    authScreenLaunchMode: kIsWeb
        ? LaunchMode.platformDefault
        : LaunchMode.externalApplication,
  );
}

Future<void> signInWithGoogle() async {
  final scopes = ['email', 'profile'];

  final googleUser = await googleSignInInstance.authenticate();

  final authorization =
      await googleUser.authorizationClient.authorizationForScopes(scopes) ??
      await googleUser.authorizationClient.authorizeScopes(scopes);

  final idToken = googleUser.authentication.idToken;
  if (idToken == null) {
    throw AuthException('No ID Token found.');
  }

  await supabase.auth.signInWithIdToken(
    provider: OAuthProvider.google,
    idToken: idToken,
    accessToken: authorization.accessToken,
  );
}
