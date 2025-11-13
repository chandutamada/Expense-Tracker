import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../stores/expense_store.dart';
import '../../stores/category_store.dart';
import '../../stores/currency_store.dart';
import '../../widgets/expense_card.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/date_range_picker.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_fab.dart';
import '../../constants/app_constants.dart';
import 'add_expense_screen.dart';

/// Screen for managing and viewing expenses
class ExpensesScreen extends StatefulWidget {
  final ExpenseStore expenseStore;
  final CategoryStore categoryStore;
  final CurrencyStore currencyStore;

  const ExpensesScreen({
    super.key,
    required this.expenseStore,
    required this.categoryStore,
    required this.currencyStore,
  });

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final _searchController = TextEditingController();
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    await widget.expenseStore.loadExpenses();
    await widget.categoryStore.loadCategories();
  }

  void _toggleFilters() {
    setState(() {
      _showFilters = !_showFilters;
    });
  }

  void _clearFilters() {
    widget.expenseStore.clearFilters();
    _searchController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses'),
        actions: [
          IconButton(
            icon: Icon(_showFilters ? Icons.filter_list_off : Icons.filter_list),
            onPressed: _toggleFilters,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadData,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Original body content
          Observer(
            builder: (context) {
              if (widget.expenseStore.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              return Column(
                children: [
                  // Search and filters
                  if (_showFilters) _buildFiltersSection(theme),
                  
                  // Expenses list
                  Expanded(
                    child: widget.expenseStore.filteredExpenses.isEmpty
                        ? _buildEmptyState(theme)
                        : _buildExpensesList(theme),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersSection(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search field
          CustomTextField(
            label: 'Search',
            hint: 'Search expenses...',
            controller: _searchController,
            prefixIcon: const Icon(Icons.search),
            onChanged: (value) {
              widget.expenseStore.setSearchQuery(value);
            },
          ),
          
          const SizedBox(height: 16),
          
          // Date range picker
          DateRangePicker(
            label: 'Date Range',
            startDate: widget.expenseStore.startDateFilter,
            endDate: widget.expenseStore.endDateFilter,
            onDateRangeChanged: (startDate, endDate) {
              widget.expenseStore.setDateRangeFilter(startDate, endDate);
            },
          ),
          
          const SizedBox(height: 16),
          
          // Category filter
          Text(
            'Filter by Category',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          CategoryChipGrid(
            categories: widget.categoryStore.categories,
            selectedCategoryId: widget.expenseStore.categoryFilter,
            onCategorySelected: (category) {
              widget.expenseStore.setCategoryFilter(
                category.id == widget.expenseStore.categoryFilter ? null : category.id,
              );
            },
          ),
          
          const SizedBox(height: 16),
          
          // Clear filters button
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _clearFilters,
                  child: const Text('Clear Filters'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long,
            size: 64,
            color: theme.colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No expenses found',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start by adding your first expense',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).pushNamed('/add-expense');
            },
            icon: const Icon(Icons.add),
            label: const Text('Add Expense'),
          ),
        ],
      ),
    );
  }

  Widget _buildExpensesList(ThemeData theme) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.expenseStore.filteredExpenses.length,
      itemBuilder: (context, index) {
        final expense = widget.expenseStore.filteredExpenses[index];
        final category = widget.categoryStore.getCategoryById(expense.categoryId);
        
        return ExpenseCard(
          expense: expense,
          category: category,
          onTap: () {
            // Navigate to expense details
            Navigator.of(context).pushNamed('/expense-details', arguments: expense);
          },
          onEdit: () {
            // Navigate to edit expense screen
            Navigator.of(context).pushNamed('/edit-expense', arguments: expense);
          },
          onDelete: () {
            _showDeleteConfirmation(expense);
          },
        );
      },
    );
  }

  void _showDeleteConfirmation(expense) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Expense'),
        content: const Text('Are you sure you want to delete this expense? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              widget.expenseStore.deleteExpense(expense.id);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
