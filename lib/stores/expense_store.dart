import 'package:mobx/mobx.dart';
import '../models/expense.dart';
import '../models/category.dart';
import '../services/database_service.dart';

part 'expense_store.g.dart';

/// MobX store for managing expense data and operations
class ExpenseStore = _ExpenseStore with _$ExpenseStore;

abstract class _ExpenseStore with Store {
  final DatabaseService _databaseService = DatabaseService();

  @observable
  ObservableList<Expense> expenses = ObservableList<Expense>();

  @observable
  ObservableList<Expense> filteredExpenses = ObservableList<Expense>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  DateTime? startDateFilter;

  @observable
  DateTime? endDateFilter;

  @observable
  String? categoryFilter;

  @observable
  String searchQuery = '';

  @computed
  double get totalExpenses => filteredExpenses.fold(0.0, (sum, expense) => sum + expense.amount);

  @computed
  Map<String, double> get expensesByCategory {
    final Map<String, double> categoryTotals = {};
    for (final expense in filteredExpenses) {
      categoryTotals[expense.categoryId] = 
          (categoryTotals[expense.categoryId] ?? 0) + expense.amount;
    }
    return categoryTotals;
  }

  @computed
  double get monthlyExpenses {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);
    
    return expenses
        .where((expense) => 
            expense.date.isAfter(startOfMonth.subtract(const Duration(days: 1))) &&
            expense.date.isBefore(endOfMonth.add(const Duration(days: 1))))
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }
  
  @computed
  double get monthlyIncome {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);
    
    // Income is tracked as negative expenses in some systems
    // If your app tracks income separately, adjust this logic
    return expenses
        .where((expense) => 
            expense.date.isAfter(startOfMonth.subtract(const Duration(days: 1))) &&
            expense.date.isBefore(endOfMonth.add(const Duration(days: 1))) &&
            expense.amount < 0)
        .fold(0.0, (sum, expense) => sum - expense.amount); // Negate to get positive value
  }

  @computed
  List<Expense> get recentExpenses {
    final sortedExpenses = List<Expense>.from(expenses);
    sortedExpenses.sort((a, b) => b.date.compareTo(a.date));
    return sortedExpenses.take(5).toList();
  }

  @action
  Future<void> loadExpenses() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      final loadedExpenses = await _databaseService.getAllExpenses();
      expenses.clear();
      expenses.addAll(loadedExpenses);
      
      applyFilters();
    } catch (e) {
      errorMessage = 'Failed to load expenses: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> addExpense(Expense expense) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      await _databaseService.insertExpense(expense);
      expenses.add(expense);
      applyFilters();
    } catch (e) {
      errorMessage = 'Failed to add expense: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> updateExpense(Expense expense) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      await _databaseService.updateExpense(expense);
      final index = expenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        expenses[index] = expense;
        applyFilters();
      }
    } catch (e) {
      errorMessage = 'Failed to update expense: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> deleteExpense(String expenseId) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      await _databaseService.deleteExpense(expenseId);
      expenses.removeWhere((expense) => expense.id == expenseId);
      applyFilters();
    } catch (e) {
      errorMessage = 'Failed to delete expense: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  void setDateRangeFilter(DateTime? startDate, DateTime? endDate) {
    startDateFilter = startDate;
    endDateFilter = endDate;
    applyFilters();
  }

  @action
  void setCategoryFilter(String? categoryId) {
    categoryFilter = categoryId;
    applyFilters();
  }

  @action
  void setSearchQuery(String query) {
    searchQuery = query;
    applyFilters();
  }

  @action
  void clearFilters() {
    startDateFilter = null;
    endDateFilter = null;
    categoryFilter = null;
    searchQuery = '';
    applyFilters();
  }

  @action
  void applyFilters() {
    filteredExpenses.clear();
    
    List<Expense> filtered = List.from(expenses);
    
    // Apply date range filter
    if (startDateFilter != null) {
      filtered = filtered.where((expense) => 
          expense.date.isAfter(startDateFilter!.subtract(const Duration(days: 1)))).toList();
    }
    
    if (endDateFilter != null) {
      filtered = filtered.where((expense) => 
          expense.date.isBefore(endDateFilter!.add(const Duration(days: 1)))).toList();
    }
    
    // Apply category filter
    if (categoryFilter != null && categoryFilter!.isNotEmpty) {
      filtered = filtered.where((expense) => expense.categoryId == categoryFilter).toList();
    }
    
    // Apply search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((expense) => 
          expense.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          (expense.description?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false)).toList();
    }
    
    filteredExpenses.addAll(filtered);
  }

  @action
  void clearError() {
    errorMessage = null;
  }
}
