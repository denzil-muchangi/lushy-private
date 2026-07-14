class UserModel {
  final String uid;
  final String email;
  final String role; // 'creator' or 'viewer'
  final int tokens;
  final String? bio;
  final List<String>? socialLinks;
  final String? profileImageUrl;

  UserModel({
    required this.uid,
    required this.email,
    required this.role,
    this.tokens = 0,
    this.bio,
    this.socialLinks,
    this.profileImageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
      'tokens': tokens,
      'bio': bio,
      'socialLinks': socialLinks,
      'profileImageUrl': profileImageUrl,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? 'viewer',
      tokens: map['tokens'] ?? 0,
      bio: map['bio'],
      socialLinks: List<String>.from(map['socialLinks'] ?? []),
      profileImageUrl: map['profileImageUrl'],
    );
  }
}
