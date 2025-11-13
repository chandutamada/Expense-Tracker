import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker_pro/models/expense.dart';
import 'package:expense_tracker_pro/models/category.dart';
import 'package:expense_tracker_pro/models/user.dart';
import 'package:expense_tracker_pro/models/budget.dart';
import 'package:expense_tracker_pro/stores/expense_store.dart';
import 'package:expense_tracker_pro/stores/category_store.dart';
import 'package:expense_tracker_pro/stores/auth_store.dart';
import 'package:expense_tracker_pro/stores/budget_store.dart';

void main() {
  group('Model Tests', () {
    test('Expense model creates correctly', () {
      final expense = Expense(
        title: 'Test Expense',
        amount: 50.0,
        categoryId: 'food',
        date: DateTime.now(),
        description: 'Test description',
      );

      expect(expense.title, 'Test Expense');
      expect(expense.amount, 50.0);
      expect(expense.categoryId, 'food');
      expect(expense.description, 'Test description');
    });

    test('Expense model converts to/from map correctly', () {
      final originalExpense = Expense(
        title: 'Test Expense',
        amount: 50.0,
        categoryId: 'food',
        date: DateTime(2023, 1, 1),
        description: 'Test description',
      );

      final map = originalExpense.toMap();
      final restoredExpense = Expense.fromMap(map);

      expect(restoredExpense.title, originalExpense.title);
      expect(restoredExpense.amount, originalExpense.amount);
      expect(restoredExpense.categoryId, originalExpense.categoryId);
      expect(restoredExpense.description, originalExpense.description);
    });

    test('Category model creates correctly', () {
      final category = Category(
        id: 'food',
        name: 'Food',
        icon: Icons.restaurant,
        color: Colors.green,
        budgetLimit: 500.0,
      );

      expect(category.id, 'food');
      expect(category.name, 'Food');
      expect(category.icon, Icons.restaurant);
      expect(category.color, Colors.green);
      expect(category.budgetLimit, 500.0);
    });

    test('User model creates correctly', () {
      final user = User(
        id: 'user1',
        email: 'test@example.com',
        name: 'Test User',
        createdAt: DateTime.now(),
        monthlyBudget: 1000.0,
      );

      expect(user.id, 'user1');
      expect(user.email, 'test@example.com');
      expect(user.name, 'Test User');
      expect(user.monthlyBudget, 1000.0);
    });

    test('Budget model creates correctly', () {
      final budget = Budget(
        id: 'budget1',
        categoryId: 'food',
        amount: 500.0,
        startDate: DateTime(2023, 1, 1),
        endDate: DateTime(2023, 1, 31),
      );

      expect(budget.id, 'budget1');
      expect(budget.categoryId, 'food');
      expect(budget.amount, 500.0);
      expect(budget.isActive, true);
    });
  });

  group('Store Tests', () {
    test('ExpenseStore initializes correctly', () {
      final store = ExpenseStore();
      
      expect(store.expenses.length, 0);
      expect(store.filteredExpenses.length, 0);
      expect(store.isLoading, false);
      expect(store.errorMessage, null);
      expect(store.totalExpenses, 0.0);
    });

    test('ExpenseStore calculates total expenses correctly', () {
      final store = ExpenseStore();
      
      // Add test expenses
      store.expenses.addAll([
        Expense(
          title: 'Expense 1',
          amount: 100.0,
          categoryId: 'food',
          date: DateTime.now(),
        ),
        Expense(
          title: 'Expense 2',
          amount: 50.0,
          categoryId: 'transport',
          date: DateTime.now(),
        ),
      ]);
      
      store.applyFilters();
      
      expect(store.totalExpenses, 150.0);
    });

    test('CategoryStore initializes correctly', () {
      final store = CategoryStore();
      
      expect(store.categories.length, 0);
      expect(store.isLoading, false);
      expect(store.errorMessage, null);
    });

    test('AuthStore initializes correctly', () {
      final store = AuthStore();
      
      expect(store.currentUser, null);
      expect(store.isLoading, false);
      expect(store.isLoggedIn, false);
      expect(store.errorMessage, null);
    });

    test('BudgetStore initializes correctly', () {
      final store = BudgetStore();
      
      expect(store.budgets.length, 0);
      expect(store.isLoading, false);
      expect(store.errorMessage, null);
    });
  });

  group('Business Logic Tests', () {
    test('Budget calculates remaining days correctly', () {
      final now = DateTime.now();
      final budget = Budget(
        id: 'budget1',
        amount: 1000.0,
        startDate: now.subtract(const Duration(days: 10)),
        endDate: now.add(const Duration(days: 20)),
      );

      expect(budget.getRemainingDays(), 20);
    });

    test('Budget checks if active for date correctly', () {
      final now = DateTime.now();
      final budget = Budget(
        id: 'budget1',
        amount: 1000.0,
        startDate: now.subtract(const Duration(days: 1)),
        endDate: now.add(const Duration(days: 1)),
      );

      expect(budget.isActiveForDate(now), true);
      expect(budget.isActiveForDate(now.add(const Duration(days: 2))), false);
    });

    test('Expense categories are predefined correctly', () {
      final categories = ExpenseCategories.defaultCategories;
      
      expect(categories.length, greaterThan(0));
      expect(categories.any((cat) => cat.id == 'food'), true);
      expect(categories.any((cat) => cat.id == 'transport'), true);
      expect(categories.any((cat) => cat.id == 'entertainment'), true);
    });

    test('Category lookup by ID works correctly', () {
      final category = ExpenseCategories.getCategoryById('food');
      
      expect(category, isNotNull);
      expect(category!.name, 'Food');
    });
  });
}
