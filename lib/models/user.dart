class User {
  final String uid;
  final String email;
  final List<int> favorites;
  final List<String> purchasedThemes;
  final bool isPremium;
  final DateTime createdAt;

  User({
    required this.uid,
    required this.email,
    required this.favorites,
    required this.purchasedThemes,
    required this.isPremium,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] as String,
      email: json['email'] as String,
      favorites: List<int>.from(json['favorites'] as List),
      purchasedThemes: List<String>.from(json['purchased_themes'] as List),
      isPremium: json['is_premium'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'favorites': favorites,
      'purchased_themes': purchasedThemes,
      'is_premium': isPremium,
      'created_at': createdAt.toIso8601String(),
    };
  }

  User copyWith({
    String? uid,
    String? email,
    List<int>? favorites,
    List<String>? purchasedThemes,
    bool? isPremium,
    DateTime? createdAt,
  }) {
    return User(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      favorites: favorites ?? this.favorites,
      purchasedThemes: purchasedThemes ?? this.purchasedThemes,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}