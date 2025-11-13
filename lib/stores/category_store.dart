import 'package:mobx/mobx.dart';
import '../models/category.dart';
import '../services/database_service.dart';

part 'category_store.g.dart';

/// MobX store for managing category data and operations
class CategoryStore = _CategoryStore with _$CategoryStore;

abstract class _CategoryStore with Store {
  final DatabaseService _databaseService = DatabaseService();

  @observable
  ObservableList<Category> categories = ObservableList<Category>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  List<Category> get defaultCategories => ExpenseCategories.defaultCategories;

  @computed
  Map<String, Category> get categoryMap {
    final Map<String, Category> map = {};
    for (final category in categories) {
      map[category.id] = category;
    }
    return map;
  }

  @action
  Future<void> loadCategories() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // Load default categories first
      categories.clear();
      categories.addAll(defaultCategories);
      
      // Load custom categories from database if any
      final customCategories = await _databaseService.getCustomCategories();
      categories.addAll(customCategories);
    } catch (e) {
      errorMessage = 'Failed to load categories: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> updateCategoryBudget(String categoryId, double? budgetLimit) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      final categoryIndex = categories.indexWhere((cat) => cat.id == categoryId);
      if (categoryIndex != -1) {
        final updatedCategory = categories[categoryIndex].copyWith(budgetLimit: budgetLimit);
        categories[categoryIndex] = updatedCategory;
        
        // Save to database if it's a custom category
        if (categoryId.startsWith('custom_')) {
          await _databaseService.updateCategory(updatedCategory);
        }
      }
    } catch (e) {
      errorMessage = 'Failed to update category budget: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> addCustomCategory(Category category) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      await _databaseService.insertCategory(category);
      categories.add(category);
    } catch (e) {
      errorMessage = 'Failed to add custom category: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> deleteCustomCategory(String categoryId) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // Only allow deletion of custom categories
      if (categoryId.startsWith('custom_')) {
        await _databaseService.deleteCategory(categoryId);
        categories.removeWhere((cat) => cat.id == categoryId);
      }
    } catch (e) {
      errorMessage = 'Failed to delete custom category: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Category? getCategoryById(String categoryId) {
    try {
      return categories.firstWhere((category) => category.id == categoryId);
    } catch (e) {
      return null;
    }
  }

  @action
  void clearError() {
    errorMessage = null;
  }
}
