// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CurrencyStore on _CurrencyStore, Store {
  Computed<String>? _$currencySymbolComputed;

  @override
  String get currencySymbol => (_$currencySymbolComputed ??= Computed<String>(
    () => super.currencySymbol,
    name: '_CurrencyStore.currencySymbol',
  )).value;
  Computed<String>? _$currencyNameComputed;

  @override
  String get currencyName => (_$currencyNameComputed ??= Computed<String>(
    () => super.currencyName,
    name: '_CurrencyStore.currencyName',
  )).value;
  Computed<String>? _$currencyFlagComputed;

  @override
  String get currencyFlag => (_$currencyFlagComputed ??= Computed<String>(
    () => super.currencyFlag,
    name: '_CurrencyStore.currencyFlag',
  )).value;

  late final _$selectedCurrencyAtom = Atom(
    name: '_CurrencyStore.selectedCurrency',
    context: context,
  );

  @override
  String get selectedCurrency {
    _$selectedCurrencyAtom.reportRead();
    return super.selectedCurrency;
  }

  @override
  set selectedCurrency(String value) {
    _$selectedCurrencyAtom.reportWrite(value, super.selectedCurrency, () {
      super.selectedCurrency = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_CurrencyStore.isLoading',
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
    name: '_CurrencyStore.errorMessage',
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

  late final _$initializeCurrencyAsyncAction = AsyncAction(
    '_CurrencyStore.initializeCurrency',
    context: context,
  );

  @override
  Future<void> initializeCurrency() {
    return _$initializeCurrencyAsyncAction.run(
      () => super.initializeCurrency(),
    );
  }

  late final _$setCurrencyAsyncAction = AsyncAction(
    '_CurrencyStore.setCurrency',
    context: context,
  );

  @override
  Future<void> setCurrency(String currencyCode) {
    return _$setCurrencyAsyncAction.run(() => super.setCurrency(currencyCode));
  }

  late final _$_CurrencyStoreActionController = ActionController(
    name: '_CurrencyStore',
    context: context,
  );

  @override
  void clearError() {
    final _$actionInfo = _$_CurrencyStoreActionController.startAction(
      name: '_CurrencyStore.clearError',
    );
    try {
      return super.clearError();
    } finally {
      _$_CurrencyStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
selectedCurrency: ${selectedCurrency},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
currencySymbol: ${currencySymbol},
currencyName: ${currencyName},
currencyFlag: ${currencyFlag}
    ''';
  }
}
