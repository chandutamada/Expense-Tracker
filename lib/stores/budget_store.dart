import 'package:mobx/mobx.dart';
import '../models/budget.dart';
import '../services/database_service.dart';

part 'budget_store.g.dart';

/// MobX store for managing budget data and operations
class BudgetStore = _BudgetStore with _$BudgetStore;

abstract class _BudgetStore with Store {
  final DatabaseService _databaseService = DatabaseService();

  @observable
  ObservableList<Budget> budgets = ObservableList<Budget>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  List<Budget> get activeBudgets {
    final now = DateTime.now();
    return budgets.where((budget) => budget.isActiveForDate(now)).toList();
  }

  @computed
  Budget? get overallMonthlyBudget {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);
    
    try {
      return budgets.firstWhere(
        (budget) => budget.categoryId == null && 
                    budget.isActiveForDate(now),
      );
    } catch (e) {
      // No monthly budget found, return null to indicate no budget is set
      return null;
    }
  }

  @computed
  Map<String, Budget> get categoryBudgets {
    final Map<String, Budget> categoryBudgetMap = {};
    final now = DateTime.now();
    
    for (final budget in budgets) {
      if (budget.categoryId != null && budget.isActiveForDate(now)) {
        categoryBudgetMap[budget.categoryId!] = budget;
      }
    }
    
    return categoryBudgetMap;
  }

  @action
  Future<void> loadBudgets() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      final loadedBudgets = await _databaseService.getAllBudgets();
      budgets.clear();
      budgets.addAll(loadedBudgets);
    } catch (e) {
      errorMessage = 'Failed to load budgets: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> addBudget(Budget budget) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      await _databaseService.insertBudget(budget);
      budgets.add(budget);
    } catch (e) {
      errorMessage = 'Failed to add budget: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> updateBudget(Budget budget) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      await _databaseService.updateBudget(budget);
      final index = budgets.indexWhere((b) => b.id == budget.id);
      if (index != -1) {
        budgets[index] = budget;
      }
    } catch (e) {
      errorMessage = 'Failed to update budget: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> deleteBudget(String budgetId) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      await _databaseService.deleteBudget(budgetId);
      budgets.removeWhere((budget) => budget.id == budgetId);
    } catch (e) {
      errorMessage = 'Failed to delete budget: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> setMonthlyBudget(double amount) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1);
      final endOfMonth = DateTime(now.year, now.month + 1, 0);
      
      // Deactivate existing monthly budget
      for (final budget in budgets) {
        if (budget.categoryId == null && budget.isActiveForDate(now)) {
          await updateBudget(budget.copyWith(isActive: false));
        }
      }
      
      // Create new monthly budget
      final monthlyBudget = Budget(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        amount: amount,
        startDate: startOfMonth,
        endDate: endOfMonth,
      );
      
      await addBudget(monthlyBudget);
    } catch (e) {
      errorMessage = 'Failed to set monthly budget: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> setCategoryBudget(String categoryId, double amount) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1);
      final endOfMonth = DateTime(now.year, now.month + 1, 0);
      
      // Deactivate existing category budget
      for (final budget in budgets) {
        if (budget.categoryId == categoryId && budget.isActiveForDate(now)) {
          await updateBudget(budget.copyWith(isActive: false));
        }
      }
      
      // Create new category budget
      final categoryBudget = Budget(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        categoryId: categoryId,
        amount: amount,
        startDate: startOfMonth,
        endDate: endOfMonth,
      );
      
      await addBudget(categoryBudget);
    } catch (e) {
      errorMessage = 'Failed to set category budget: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  void clearError() {
    errorMessage = null;
  }
}
