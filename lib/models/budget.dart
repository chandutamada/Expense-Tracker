/// Represents a budget entry for a specific category or overall monthly budget
class Budget {
  final String id;
  final String? categoryId; // null for overall budget
  final double amount;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  Budget({
    required this.id,
    this.categoryId,
    required this.amount,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
  });

  /// Creates a Budget from a Map (useful for database operations)
  factory Budget.fromMap(Map<String, dynamic> map) {
    return Budget(
      id: map['id'] as String,
      categoryId: map['category_id'] as String?,
      amount: (map['amount'] as num).toDouble(),
      startDate: DateTime.fromMillisecondsSinceEpoch(map['start_date'] as int),
      endDate: DateTime.fromMillisecondsSinceEpoch(map['end_date'] as int),
      isActive: (map['is_active'] as int) == 1,
    );
  }

  /// Converts a Budget to a Map (useful for database operations)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'amount': amount,
      'start_date': startDate.millisecondsSinceEpoch,
      'end_date': endDate.millisecondsSinceEpoch,
      'is_active': isActive ? 1 : 0,
    };
  }

  /// Creates a copy of this budget with updated fields
  Budget copyWith({
    String? id,
    String? categoryId,
    double? amount,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) {
    return Budget(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      amount: amount ?? this.amount,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }

  /// Checks if the budget is currently active for the given date
  bool isActiveForDate(DateTime date) {
    return isActive && 
           date.isAfter(startDate.subtract(const Duration(days: 1))) && 
           date.isBefore(endDate.add(const Duration(days: 1)));
  }

  /// Gets the remaining days in the budget period
  int getRemainingDays() {
    final now = DateTime.now();
    if (now.isAfter(endDate)) return 0;
    return endDate.difference(now).inDays;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Budget && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Budget(id: $id, categoryId: $categoryId, amount: $amount, startDate: $startDate, endDate: $endDate)';
  }
}
