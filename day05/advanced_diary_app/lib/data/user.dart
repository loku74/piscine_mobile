import 'package:supabase_flutter/supabase_flutter.dart';

class AppUser {
  final String id;
  final String email;
  final String fullName;
  final String photoUrl;

  AppUser({
    required this.id,
    required this.email,
    required this.fullName,
    required this.photoUrl,
  });

  factory AppUser.fromSupabaseUser(User user) {
    final metadata = user.userMetadata ?? {};
    return AppUser(
      id: user.id,
      email: user.email ?? metadata['email'] as String,
      fullName: metadata['full_name'] as String,
      photoUrl: metadata['avatar_url'] as String,
    );
  }
}
