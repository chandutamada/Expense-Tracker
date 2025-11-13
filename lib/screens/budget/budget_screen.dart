import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../stores/budget_store.dart';
import '../../stores/category_store.dart';
import '../../stores/expense_store.dart';
import '../../stores/currency_store.dart';
import '../../models/budget.dart';

class BudgetScreen extends StatefulWidget {
  final BudgetStore budgetStore;
  final CategoryStore categoryStore;
  final ExpenseStore expenseStore;
  final CurrencyStore currencyStore;

  const BudgetScreen({
    super.key,
    required this.budgetStore,
    required this.categoryStore,
    required this.expenseStore,
    required this.currencyStore,
  });

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await widget.budgetStore.loadBudgets();
    await widget.categoryStore.loadCategories();
    await widget.expenseStore.loadExpenses();
  }

  Color _getProgressBarColor(double progress) {
    if (progress >= 1.0) {
      return const Color(0xFFE91E63); // Overspend - Red
    } else if (progress >= 0.8) {
      return Colors.orange; // Risk of overspend - Orange
    } else {
      return const Color(0xFF4CAF50); // Normal - Green
    }
  }

  String _getStatusText(double spent, double budget, double progress) {
    if (progress >= 1.0) {
      return 'Overspend ${NumberFormat.currency(symbol: widget.currencyStore.currencySymbol).format(spent)}/${NumberFormat.currency(symbol: widget.currencyStore.currencySymbol).format(budget)}';
    } else if (progress >= 0.8) {
      return 'Risk of overspend ${NumberFormat.currency(symbol: widget.currencyStore.currencySymbol).format(spent)}/${NumberFormat.currency(symbol: widget.currencyStore.currencySymbol).format(budget)}';
    } else {
      return 'Expense ${NumberFormat.currency(symbol: widget.currencyStore.currencySymbol).format(spent)}/${NumberFormat.currency(symbol: widget.currencyStore.currencySymbol).format(budget)}';
    }
  }

  Color _getStatusTextColor(double progress) {
    if (progress >= 1.0) {
      return const Color(0xFFE91E63); // Red
    } else if (progress >= 0.8) {
      return Colors.orange;
    } else {
      return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Observer(
        builder: (context) {
          return CustomScrollView(
            slivers: [
              // Header
              SliverAppBar(
                backgroundColor: const Color(0xFF9C27B0),
                expandedHeight: 80,
                floating: false,
                pinned: true,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    // Navigate to home screen
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                ),
                flexibleSpace: const FlexibleSpaceBar(
                  title: Text(
                    'Budgets',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: false,
                ),
              ),

              // Budget Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Periodic Section
                      _buildPeriodicSection(),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _buildSetBudgetButton(),
    );
  }

  Widget _buildPeriodicSection() {
    final expensesByCategory = widget.expenseStore.expensesByCategory;
    final categoryBudgets = widget.budgetStore.categoryBudgets;
    
    if (categoryBudgets.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                size: 64,
                color: Colors.grey[600],
              ),
              const SizedBox(height: 16),
              Text(
                'No budgets set yet',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tap "Set budget" to create your first budget',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Periodic',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 20),
          ...categoryBudgets.entries.map((entry) {
            final categoryId = entry.key;
            final budget = entry.value;
            final spent = expensesByCategory[categoryId] ?? 0.0;
            final progress = (spent / budget.amount).clamp(0.0, 2.0);
            
            return _buildBudgetCategoryItem(categoryId, spent, budget, progress);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildBudgetCategoryItem(String categoryId, double spent, Budget budget, double progress) {
    final category = widget.categoryStore.getCategoryById(categoryId);
    if (category == null) return const SizedBox.shrink();

    final statusColor = _getProgressBarColor(progress);
    final statusText = _getStatusText(spent, budget.amount, progress);
    final statusTextColor = _getStatusTextColor(progress);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: statusTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress > 1.0 ? 1.0 : progress,
              minHeight: 12,
              backgroundColor: statusColor.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSetBudgetButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _showSetBudgetDialog,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2196F3),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Set budget',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _showSetBudgetDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 20),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[600],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              // Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Set Budget',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Budget options
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    // Overall monthly budget option
                    _buildBudgetOptionCard(
                      'Overall Monthly Budget',
                      'Set a budget for all expenses',
                      Icons.account_balance_wallet,
                      () => _setOverallMonthlyBudget(),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    const Text(
                      'Category Budgets',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Category budgets
                    ...widget.categoryStore.categories.map((category) =>
                      _buildCategoryBudgetOption(category),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBudgetOptionCard(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[700]!),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF9C27B0).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFF9C27B0), size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.grey[600], size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryBudgetOption(category) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () => _setCategoryBudget(category),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[700]!),
          ),
          child: Row(
            children: [
              Icon(category.icon, color: category.color, size: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  category.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[600], size: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _setOverallMonthlyBudget() {
    Navigator.pop(context); // Close the modal
    
    final controller = TextEditingController();
    final existingBudget = widget.budgetStore.overallMonthlyBudget;
    
    if (existingBudget != null && existingBudget.amount > 0) {
      controller.text = existingBudget.amount.toStringAsFixed(2);
    }
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Set Monthly Budget',
          style: TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Enter monthly budget',
            hintStyle: TextStyle(color: Colors.grey[400]),
            filled: true,
            fillColor: Colors.grey[800],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[700]!),
            ),
            prefixText: widget.currencyStore.currencySymbol + ' ',
            prefixStyle: const TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              final amount = double.tryParse(controller.text);
              if (amount != null && amount > 0) {
                await widget.budgetStore.setMonthlyBudget(amount);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Monthly budget set successfully'),
                    backgroundColor: Color(0xFF9C27B0),
                  ),
                );
              }
            },
            child: const Text(
              'Save',
              style: TextStyle(color: Color(0xFF9C27B0)),
            ),
          ),
        ],
      ),
    );
  }

  void _setCategoryBudget(category) {
    Navigator.pop(context); // Close the modal
    
    final controller = TextEditingController();
    final existingBudget = widget.budgetStore.categoryBudgets[category.id];
    
    if (existingBudget != null && existingBudget.amount > 0) {
      controller.text = existingBudget.amount.toStringAsFixed(2);
    }
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          'Set Budget for ${category.name}',
          style: const TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Enter budget amount',
            hintStyle: TextStyle(color: Colors.grey[400]),
            filled: true,
            fillColor: Colors.grey[800],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[700]!),
            ),
            prefixText: widget.currencyStore.currencySymbol + ' ',
            prefixStyle: const TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              final amount = double.tryParse(controller.text);
              if (amount != null && amount > 0) {
                await widget.budgetStore.setCategoryBudget(category.id, amount);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${category.name} budget set successfully'),
                    backgroundColor: const Color(0xFF9C27B0),
                  ),
                );
              }
            },
            child: const Text(
              'Save',
              style: TextStyle(color: Color(0xFF9C27B0)),
            ),
          ),
        ],
      ),
    );
  }
}