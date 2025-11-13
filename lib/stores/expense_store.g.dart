// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ExpenseStore on _ExpenseStore, Store {
  Computed<double>? _$totalExpensesComputed;

  @override
  double get totalExpenses => (_$totalExpensesComputed ??= Computed<double>(
    () => super.totalExpenses,
    name: '_ExpenseStore.totalExpenses',
  )).value;
  Computed<Map<String, double>>? _$expensesByCategoryComputed;

  @override
  Map<String, double> get expensesByCategory =>
      (_$expensesByCategoryComputed ??= Computed<Map<String, double>>(
        () => super.expensesByCategory,
        name: '_ExpenseStore.expensesByCategory',
      )).value;
  Computed<double>? _$monthlyExpensesComputed;

  @override
  double get monthlyExpenses => (_$monthlyExpensesComputed ??= Computed<double>(
    () => super.monthlyExpenses,
    name: '_ExpenseStore.monthlyExpenses',
  )).value;
  Computed<List<Expense>>? _$recentExpensesComputed;

  @override
  List<Expense> get recentExpenses =>
      (_$recentExpensesComputed ??= Computed<List<Expense>>(
        () => super.recentExpenses,
        name: '_ExpenseStore.recentExpenses',
      )).value;

  late final _$expensesAtom = Atom(
    name: '_ExpenseStore.expenses',
    context: context,
  );

  @override
  ObservableList<Expense> get expenses {
    _$expensesAtom.reportRead();
    return super.expenses;
  }

  @override
  set expenses(ObservableList<Expense> value) {
    _$expensesAtom.reportWrite(value, super.expenses, () {
      super.expenses = value;
    });
  }

  late final _$filteredExpensesAtom = Atom(
    name: '_ExpenseStore.filteredExpenses',
    context: context,
  );

  @override
  ObservableList<Expense> get filteredExpenses {
    _$filteredExpensesAtom.reportRead();
    return super.filteredExpenses;
  }

  @override
  set filteredExpenses(ObservableList<Expense> value) {
    _$filteredExpensesAtom.reportWrite(value, super.filteredExpenses, () {
      super.filteredExpenses = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_ExpenseStore.isLoading',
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
    name: '_ExpenseStore.errorMessage',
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

  late final _$startDateFilterAtom = Atom(
    name: '_ExpenseStore.startDateFilter',
    context: context,
  );

  @override
  DateTime? get startDateFilter {
    _$startDateFilterAtom.reportRead();
    return super.startDateFilter;
  }

  @override
  set startDateFilter(DateTime? value) {
    _$startDateFilterAtom.reportWrite(value, super.startDateFilter, () {
      super.startDateFilter = value;
    });
  }

  late final _$endDateFilterAtom = Atom(
    name: '_ExpenseStore.endDateFilter',
    context: context,
  );

  @override
  DateTime? get endDateFilter {
    _$endDateFilterAtom.reportRead();
    return super.endDateFilter;
  }

  @override
  set endDateFilter(DateTime? value) {
    _$endDateFilterAtom.reportWrite(value, super.endDateFilter, () {
      super.endDateFilter = value;
    });
  }

  late final _$categoryFilterAtom = Atom(
    name: '_ExpenseStore.categoryFilter',
    context: context,
  );

  @override
  String? get categoryFilter {
    _$categoryFilterAtom.reportRead();
    return super.categoryFilter;
  }

  @override
  set categoryFilter(String? value) {
    _$categoryFilterAtom.reportWrite(value, super.categoryFilter, () {
      super.categoryFilter = value;
    });
  }

  late final _$searchQueryAtom = Atom(
    name: '_ExpenseStore.searchQuery',
    context: context,
  );

  @override
  String get searchQuery {
    _$searchQueryAtom.reportRead();
    return super.searchQuery;
  }

  @override
  set searchQuery(String value) {
    _$searchQueryAtom.reportWrite(value, super.searchQuery, () {
      super.searchQuery = value;
    });
  }

  late final _$loadExpensesAsyncAction = AsyncAction(
    '_ExpenseStore.loadExpenses',
    context: context,
  );

  @override
  Future<void> loadExpenses() {
    return _$loadExpensesAsyncAction.run(() => super.loadExpenses());
  }

  late final _$addExpenseAsyncAction = AsyncAction(
    '_ExpenseStore.addExpense',
    context: context,
  );

  @override
  Future<void> addExpense(Expense expense) {
    return _$addExpenseAsyncAction.run(() => super.addExpense(expense));
  }

  late final _$updateExpenseAsyncAction = AsyncAction(
    '_ExpenseStore.updateExpense',
    context: context,
  );

  @override
  Future<void> updateExpense(Expense expense) {
    return _$updateExpenseAsyncAction.run(() => super.updateExpense(expense));
  }

  late final _$deleteExpenseAsyncAction = AsyncAction(
    '_ExpenseStore.deleteExpense',
    context: context,
  );

  @override
  Future<void> deleteExpense(String expenseId) {
    return _$deleteExpenseAsyncAction.run(() => super.deleteExpense(expenseId));
  }

  late final _$_ExpenseStoreActionController = ActionController(
    name: '_ExpenseStore',
    context: context,
  );

  @override
  void setDateRangeFilter(DateTime? startDate, DateTime? endDate) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.setDateRangeFilter',
    );
    try {
      return super.setDateRangeFilter(startDate, endDate);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCategoryFilter(String? categoryId) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.setCategoryFilter',
    );
    try {
      return super.setCategoryFilter(categoryId);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSearchQuery(String query) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.setSearchQuery',
    );
    try {
      return super.setSearchQuery(query);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearFilters() {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.clearFilters',
    );
    try {
      return super.clearFilters();
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void applyFilters() {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.applyFilters',
    );
    try {
      return super.applyFilters();
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearError() {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.clearError',
    );
    try {
      return super.clearError();
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
expenses: ${expenses},
filteredExpenses: ${filteredExpenses},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
startDateFilter: ${startDateFilter},
endDateFilter: ${endDateFilter},
categoryFilter: ${categoryFilter},
searchQuery: ${searchQuery},
totalExpenses: ${totalExpenses},
expensesByCategory: ${expensesByCategory},
monthlyExpenses: ${monthlyExpenses},
recentExpenses: ${recentExpenses}
    ''';
  }
}
