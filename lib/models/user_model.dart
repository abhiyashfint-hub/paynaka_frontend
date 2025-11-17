class User {
  final String id;
  final String name;
  final String phoneNumber;
  final String? profileImage;
  final int trustScore;
  final double creditLimit;
  final double availableCredit;

  User({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.profileImage,
    required this.trustScore,
    required this.creditLimit,
    required this.availableCredit,
  });

  // Convert JSON from API to User object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? 'User',
      phoneNumber: json['phone_number'] ?? '',
      profileImage: json['profile_image'],
      trustScore: json['trust_score'] ?? 500,
      creditLimit: (json['credit_limit'] ?? 0).toDouble(),
      availableCredit: (json['available_credit'] ?? 0).toDouble(),
    );
  }

  // Convert User object to JSON (for sending to API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone_number': phoneNumber,
      'profile_image': profileImage,
      'trust_score': trustScore,
      'credit_limit': creditLimit,
      'available_credit': availableCredit,
    };
  }
}