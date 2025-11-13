import 'package:flutter/material.dart';

/// Represents an expense category with predefined categories
class Category {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final double? budgetLimit;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.budgetLimit,
  });

  /// Creates a Category from a Map (useful for database operations)
  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      name: map['name'] as String,
      icon: IconData(map['icon_code_point'] as int, fontFamily: 'MaterialIcons'),
      color: Color(map['color_value'] as int),
      budgetLimit: map['budget_limit'] as double?,
    );
  }

  /// Converts a Category to a Map (useful for database operations)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'icon_code_point': icon.codePoint,
      'color_value': color.value,
      'budget_limit': budgetLimit,
    };
  }

  /// Creates a copy of this category with updated fields
  Category copyWith({
    String? id,
    String? name,
    IconData? icon,
    Color? color,
    double? budgetLimit,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      budgetLimit: budgetLimit ?? this.budgetLimit,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Category && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Category(id: $id, name: $name, color: $color)';
  }
}

/// Predefined expense categories with their icons and colors
class ExpenseCategories {
  static const List<Category> defaultCategories = [
    Category(
      id: 'food',
      name: 'Food',
      icon: Icons.restaurant,
      color: Color(0xFF4CAF50),
    ),
    Category(
      id: 'transport',
      name: 'Transport',
      icon: Icons.directions_car,
      color: Color(0xFF2196F3),
    ),
    Category(
      id: 'entertainment',
      name: 'Entertainment',
      icon: Icons.movie,
      color: Color(0xFF9C27B0),
    ),
    Category(
      id: 'shopping',
      name: 'Shopping',
      icon: Icons.shopping_bag,
      color: Color(0xFFFF9800),
    ),
    Category(
      id: 'bills',
      name: 'Bills',
      icon: Icons.receipt,
      color: Color(0xFFF44336),
    ),
    Category(
      id: 'healthcare',
      name: 'Healthcare',
      icon: Icons.local_hospital,
      color: Color(0xFFE91E63),
    ),
    Category(
      id: 'education',
      name: 'Education',
      icon: Icons.school,
      color: Color(0xFF3F51B5),
    ),
    Category(
      id: 'travel',
      name: 'Travel',
      icon: Icons.flight,
      color: Color(0xFF00BCD4),
    ),
    Category(
      id: 'other',
      name: 'Other',
      icon: Icons.category,
      color: Color(0xFF607D8B),
    ),
  ];

  /// Gets a category by its ID
  static Category? getCategoryById(String id) {
    try {
      return defaultCategories.firstWhere((category) => category.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Gets all category names
  static List<String> getCategoryNames() {
    return defaultCategories.map((category) => category.name).toList();
  }
}
