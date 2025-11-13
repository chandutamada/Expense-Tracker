// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$BudgetStore on _BudgetStore, Store {
  Computed<List<Budget>>? _$activeBudgetsComputed;

  @override
  List<Budget> get activeBudgets =>
      (_$activeBudgetsComputed ??= Computed<List<Budget>>(
        () => super.activeBudgets,
        name: '_BudgetStore.activeBudgets',
      )).value;
  Computed<Budget?>? _$overallMonthlyBudgetComputed;

  @override
  Budget? get overallMonthlyBudget =>
      (_$overallMonthlyBudgetComputed ??= Computed<Budget?>(
        () => super.overallMonthlyBudget,
        name: '_BudgetStore.overallMonthlyBudget',
      )).value;
  Computed<Map<String, Budget>>? _$categoryBudgetsComputed;

  @override
  Map<String, Budget> get categoryBudgets =>
      (_$categoryBudgetsComputed ??= Computed<Map<String, Budget>>(
        () => super.categoryBudgets,
        name: '_BudgetStore.categoryBudgets',
      )).value;

  late final _$budgetsAtom = Atom(
    name: '_BudgetStore.budgets',
    context: context,
  );

  @override
  ObservableList<Budget> get budgets {
    _$budgetsAtom.reportRead();
    return super.budgets;
  }

  @override
  set budgets(ObservableList<Budget> value) {
    _$budgetsAtom.reportWrite(value, super.budgets, () {
      super.budgets = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_BudgetStore.isLoading',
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
    name: '_BudgetStore.errorMessage',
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

  late final _$loadBudgetsAsyncAction = AsyncAction(
    '_BudgetStore.loadBudgets',
    context: context,
  );

  @override
  Future<void> loadBudgets() {
    return _$loadBudgetsAsyncAction.run(() => super.loadBudgets());
  }

  late final _$addBudgetAsyncAction = AsyncAction(
    '_BudgetStore.addBudget',
    context: context,
  );

  @override
  Future<void> addBudget(Budget budget) {
    return _$addBudgetAsyncAction.run(() => super.addBudget(budget));
  }

  late final _$updateBudgetAsyncAction = AsyncAction(
    '_BudgetStore.updateBudget',
    context: context,
  );

  @override
  Future<void> updateBudget(Budget budget) {
    return _$updateBudgetAsyncAction.run(() => super.updateBudget(budget));
  }

  late final _$deleteBudgetAsyncAction = AsyncAction(
    '_BudgetStore.deleteBudget',
    context: context,
  );

  @override
  Future<void> deleteBudget(String budgetId) {
    return _$deleteBudgetAsyncAction.run(() => super.deleteBudget(budgetId));
  }

  late final _$setMonthlyBudgetAsyncAction = AsyncAction(
    '_BudgetStore.setMonthlyBudget',
    context: context,
  );

  @override
  Future<void> setMonthlyBudget(double amount) {
    return _$setMonthlyBudgetAsyncAction.run(
      () => super.setMonthlyBudget(amount),
    );
  }

  late final _$setCategoryBudgetAsyncAction = AsyncAction(
    '_BudgetStore.setCategoryBudget',
    context: context,
  );

  @override
  Future<void> setCategoryBudget(String categoryId, double amount) {
    return _$setCategoryBudgetAsyncAction.run(
      () => super.setCategoryBudget(categoryId, amount),
    );
  }

  late final _$_BudgetStoreActionController = ActionController(
    name: '_BudgetStore',
    context: context,
  );

  @override
  void clearError() {
    final _$actionInfo = _$_BudgetStoreActionController.startAction(
      name: '_BudgetStore.clearError',
    );
    try {
      return super.clearError();
    } finally {
      _$_BudgetStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
budgets: ${budgets},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
activeBudgets: ${activeBudgets},
overallMonthlyBudget: ${overallMonthlyBudget},
categoryBudgets: ${categoryBudgets}
    ''';
  }
}
