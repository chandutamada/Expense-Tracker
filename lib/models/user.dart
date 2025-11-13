/// Represents a user in the expense tracker application
class User {
  final String id;
  final String email;
  final String name;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final double? monthlyBudget;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.createdAt,
    this.lastLoginAt,
    this.monthlyBudget,
  });

  /// Creates a User from a Map (useful for database operations)
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      email: map['email'] as String,
      name: map['name'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
      lastLoginAt: map['last_login_at'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['last_login_at'] as int)
          : null,
      monthlyBudget: map['monthly_budget'] as double?,
    );
  }

  /// Converts a User to a Map (useful for database operations)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'created_at': createdAt.millisecondsSinceEpoch,
      'last_login_at': lastLoginAt?.millisecondsSinceEpoch,
      'monthly_budget': monthlyBudget,
    };
  }

  /// Creates a copy of this user with updated fields
  User copyWith({
    String? id,
    String? email,
    String? name,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    double? monthlyBudget,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      monthlyBudget: monthlyBudget ?? this.monthlyBudget,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name, createdAt: $createdAt)';
  }
}
