import '../models/expense.dart';
import '../models/category.dart';
import '../models/budget.dart';
import '../services/database_service.dart';

/// Utility class for adding demo data to the app
class DemoData {
  static final DatabaseService _databaseService = DatabaseService();

  /// Adds demo expenses to the database
  static Future<void> addDemoExpenses() async {
    final now = DateTime.now();
    final expenses = [
      Expense(
        title: 'Coffee at Starbucks',
        amount: 4.50,
        categoryId: 'food',
        date: now.subtract(const Duration(days: 1)),
        description: 'Morning coffee',
      ),
      Expense(
        title: 'Uber to work',
        amount: 12.30,
        categoryId: 'transport',
        date: now.subtract(const Duration(days: 1)),
        description: 'Commute to office',
      ),
      Expense(
        title: 'Netflix subscription',
        amount: 15.99,
        categoryId: 'entertainment',
        date: now.subtract(const Duration(days: 2)),
        description: 'Monthly subscription',
      ),
      Expense(
        title: 'Grocery shopping',
        amount: 85.50,
        categoryId: 'food',
        date: now.subtract(const Duration(days: 3)),
        description: 'Weekly groceries',
      ),
      Expense(
        title: 'Gas station',
        amount: 45.00,
        categoryId: 'transport',
        date: now.subtract(const Duration(days: 4)),
        description: 'Car fuel',
      ),
      Expense(
        title: 'Movie tickets',
        amount: 24.00,
        categoryId: 'entertainment',
        date: now.subtract(const Duration(days: 5)),
        description: 'Weekend movie',
      ),
      Expense(
        title: 'Electricity bill',
        amount: 120.00,
        categoryId: 'bills',
        date: now.subtract(const Duration(days: 6)),
        description: 'Monthly utility bill',
      ),
      Expense(
        title: 'New shirt',
        amount: 35.99,
        categoryId: 'shopping',
        date: now.subtract(const Duration(days: 7)),
        description: 'Casual wear',
      ),
      Expense(
        title: 'Restaurant dinner',
        amount: 65.00,
        categoryId: 'food',
        date: now.subtract(const Duration(days: 8)),
        description: 'Date night dinner',
      ),
      Expense(
        title: 'Gym membership',
        amount: 49.99,
        categoryId: 'healthcare',
        date: now.subtract(const Duration(days: 9)),
        description: 'Monthly gym fee',
      ),
    ];

    for (final expense in expenses) {
      await _databaseService.insertExpense(expense);
    }
  }

  /// Adds demo budgets to the database
  static Future<void> addDemoBudgets() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);

    final budgets = [
      // Monthly budget
      Budget(
        id: 'monthly_budget',
        amount: 3000.0,
        startDate: startOfMonth,
        endDate: endOfMonth,
      ),
      // Category budgets
      Budget(
        id: 'food_budget',
        categoryId: 'food',
        amount: 500.0,
        startDate: startOfMonth,
        endDate: endOfMonth,
      ),
      Budget(
        id: 'transport_budget',
        categoryId: 'transport',
        amount: 300.0,
        startDate: startOfMonth,
        endDate: endOfMonth,
      ),
      Budget(
        id: 'entertainment_budget',
        categoryId: 'entertainment',
        amount: 200.0,
        startDate: startOfMonth,
        endDate: endOfMonth,
      ),
    ];

    for (final budget in budgets) {
      await _databaseService.insertBudget(budget);
    }
  }

  /// Adds all demo data
  static Future<void> addAllDemoData() async {
    await addDemoExpenses();
    await addDemoBudgets();
  }
}
