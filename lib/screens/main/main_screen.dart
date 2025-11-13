import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../stores/auth_store.dart';
import '../../stores/expense_store.dart';
import '../../stores/category_store.dart';
import '../../stores/budget_store.dart';
import '../../stores/currency_store.dart';
import '../../stores/theme_store.dart';
import '../auth/login_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../expenses/add_expense_screen.dart';
import '../receipt/receipt_screen.dart';
import '../budget/budget_screen.dart';
import '../statistics/statistics_screen.dart';
import '../../widgets/custom_bottom_nav.dart';
import '../../services/secure_storage_service.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  late AuthStore _authStore;
  late ExpenseStore _expenseStore;
  late CategoryStore _categoryStore;
  late BudgetStore _budgetStore;
  late CurrencyStore _currencyStore;
  late ThemeStore _themeStore;
  
  int _currentIndex = 4; // Start with Home tab
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
    _initializeStores();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _initializeStores() async {
    _authStore = AuthStore();
    _expenseStore = ExpenseStore();
    _categoryStore = CategoryStore();
    _budgetStore = BudgetStore();
    _currencyStore = CurrencyStore();
    _themeStore = ThemeStore();

    // Initialize stores
    await _authStore.initializeAuth();
    await _expenseStore.loadExpenses();
    await _categoryStore.loadCategories();
    await _budgetStore.loadBudgets();
    await _currencyStore.initializeCurrency();
    await _themeStore.initializeTheme();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_authStore.isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF9C27B0)),
          ),
        ),
      );
    }

    if (_authStore.errorMessage != null) {
          return Scaffold(
        backgroundColor: Colors.black,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                'Error: ${_authStore.errorMessage}',
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _initializeStores,
                child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        if (!_authStore.isLoggedIn) {
      return _buildLoginScreen();
    }

    return _buildMainApp();
  }

  Widget _buildLoginScreen() {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: _LoginScreenContent(
          authStore: _authStore,
          expenseStore: _expenseStore,
          budgetStore: _budgetStore,
          onLoginSuccess: () {
            setState(() {});
          },
        ),
      ),
    );
  }

  Widget _buildMainApp() {
        return Scaffold(
      backgroundColor: Colors.black,
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: [
          // Budget (index 0)
          BudgetScreen(
            budgetStore: _budgetStore,
            expenseStore: _expenseStore,
            categoryStore: _categoryStore,
            currencyStore: _currencyStore,
          ),
          
          // Receipt (index 1)
          ReceiptScreen(
            expenseStore: _expenseStore,
            categoryStore: _categoryStore,
            currencyStore: _currencyStore,
          ),
          
          // Add Expense (index 2) - This will be shown as a modal instead
          const SizedBox(), // Placeholder
          
          // Statistics (index 3)
          StatisticsScreen(
            expenseStore: _expenseStore,
            categoryStore: _categoryStore,
            budgetStore: _budgetStore,
            currencyStore: _currencyStore,
          ),
          
          // Dashboard/Home (index 4)
          DashboardScreen(
            expenseStore: _expenseStore,
            categoryStore: _categoryStore,
            budgetStore: _budgetStore,
            currencyStore: _currencyStore,
            authStore: _authStore,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 2) {
            // Show Add Expense as a modal
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddExpenseScreen(
                  expenseStore: _expenseStore,
                  categoryStore: _categoryStore,
                  currencyStore: _currencyStore,
                ),
              ),
            );
          } else {
            setState(() {
              _currentIndex = index;
            });
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
      ),
    );
  }

  Future<void> _forceLogout() async {
    try {
      await _authStore.logout();
      if (mounted) {
        setState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Logged out successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error logging out: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _clearAllData() async {
    try {
      // Clear all data from secure storage
      final secureStorage = SecureStorageService();
      await secureStorage.deleteAll();
      
      // Just logout from auth store
      await _authStore.logout();
      
      // Reinitialize stores (they will start fresh)
      await _initializeStores();
      
      // Navigate to login screen
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => LoginScreen()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to clear data: $e')),
      );
    }
  }
}

class _LoginScreenContent extends StatelessWidget {
  final AuthStore authStore;
  final ExpenseStore expenseStore;
  final BudgetStore budgetStore;
  final VoidCallback onLoginSuccess;

  const _LoginScreenContent({
    required this.authStore,
    required this.expenseStore,
    required this.budgetStore,
    required this.onLoginSuccess,
  });

  @override
  Widget build(BuildContext context) {
    return LoginScreen();
  }
}