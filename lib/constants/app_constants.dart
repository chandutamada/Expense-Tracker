/// Application constants and configuration values
class AppConstants {
  // App information
  static const String appName = 'Expense Tracker Pro';
  static const String appVersion = '1.0.0';
  
  // Database configuration
  static const String databaseName = 'expense_tracker.db';
  static const int databaseVersion = 1;
  
  // Validation constants
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxTitleLength = 100;
  static const int maxDescriptionLength = 500;
  static const double maxAmount = 999999.99;
  
  // Date formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String dateTimeFormat = 'MMM dd, yyyy HH:mm';
  static const String monthYearFormat = 'MMMM yyyy';
  static const String timeFormat = 'HH:mm';
  
  // Currency
  static const String defaultCurrency = 'USD';
  static const String currencySymbol = '\$';
  
  // Chart configuration
  static const int maxChartDataPoints = 12;
  static const double chartAnimationDuration = 1.5;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Budget alerts
  static const double budgetWarningThreshold = 0.8; // 80% of budget
  static const double budgetDangerThreshold = 0.95; // 95% of budget
  
  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // UI constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 8.0;
  static const double cardElevation = 2.0;
  
  // Error messages
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String validationErrorMessage = 'Please check your input and try again.';
  
  // Success messages
  static const String expenseAddedMessage = 'Expense added successfully';
  static const String expenseUpdatedMessage = 'Expense updated successfully';
  static const String expenseDeletedMessage = 'Expense deleted successfully';
  static const String budgetSetMessage = 'Budget set successfully';
  
  // Default values
  static const double defaultMonthlyBudget = 1000.0;
  static const int defaultBudgetPeriodDays = 30;
  
  // File paths
  static const String receiptImagesPath = 'receipts';
  static const String exportPath = 'exports';
  
  // Export formats
  static const List<String> supportedExportFormats = ['CSV', 'PDF'];
  
  // Backup configuration
  static const int maxBackupFiles = 5;
  static const String backupFileExtension = '.backup';
}
