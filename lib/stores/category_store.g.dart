// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CategoryStore on _CategoryStore, Store {
  Computed<List<Category>>? _$defaultCategoriesComputed;

  @override
  List<Category> get defaultCategories =>
      (_$defaultCategoriesComputed ??= Computed<List<Category>>(
        () => super.defaultCategories,
        name: '_CategoryStore.defaultCategories',
      )).value;
  Computed<Map<String, Category>>? _$categoryMapComputed;

  @override
  Map<String, Category> get categoryMap =>
      (_$categoryMapComputed ??= Computed<Map<String, Category>>(
        () => super.categoryMap,
        name: '_CategoryStore.categoryMap',
      )).value;

  late final _$categoriesAtom = Atom(
    name: '_CategoryStore.categories',
    context: context,
  );

  @override
  ObservableList<Category> get categories {
    _$categoriesAtom.reportRead();
    return super.categories;
  }

  @override
  set categories(ObservableList<Category> value) {
    _$categoriesAtom.reportWrite(value, super.categories, () {
      super.categories = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_CategoryStore.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_CategoryStore.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$loadCategoriesAsyncAction = AsyncAction(
    '_CategoryStore.loadCategories',
    context: context,
  );

  @override
  Future<void> loadCategories() {
    return _$loadCategoriesAsyncAction.run(() => super.loadCategories());
  }

  late final _$updateCategoryBudgetAsyncAction = AsyncAction(
    '_CategoryStore.updateCategoryBudget',
    context: context,
  );

  @override
  Future<void> updateCategoryBudget(String categoryId, double? budgetLimit) {
    return _$updateCategoryBudgetAsyncAction.run(
      () => super.updateCategoryBudget(categoryId, budgetLimit),
    );
  }

  late final _$addCustomCategoryAsyncAction = AsyncAction(
    '_CategoryStore.addCustomCategory',
    context: context,
  );

  @override
  Future<void> addCustomCategory(Category category) {
    return _$addCustomCategoryAsyncAction.run(
      () => super.addCustomCategory(category),
    );
  }

  late final _$deleteCustomCategoryAsyncAction = AsyncAction(
    '_CategoryStore.deleteCustomCategory',
    context: context,
  );

  @override
  Future<void> deleteCustomCategory(String categoryId) {
    return _$deleteCustomCategoryAsyncAction.run(
      () => super.deleteCustomCategory(categoryId),
    );
  }

  late final _$_CategoryStoreActionController = ActionController(
    name: '_CategoryStore',
    context: context,
  );

  @override
  Category? getCategoryById(String categoryId) {
    final _$actionInfo = _$_CategoryStoreActionController.startAction(
      name: '_CategoryStore.getCategoryById',
    );
    try {
      return super.getCategoryById(categoryId);
    } finally {
      _$_CategoryStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearError() {
    final _$actionInfo = _$_CategoryStoreActionController.startAction(
      name: '_CategoryStore.clearError',
    );
    try {
      return super.clearError();
    } finally {
      _$_CategoryStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
categories: ${categories},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
defaultCategories: ${defaultCategories},
categoryMap: ${categoryMap}
    ''';
  }
}
