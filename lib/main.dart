import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'theme/app_theme.dart';
import 'screens/main/main_screen.dart';
import 'constants/app_constants.dart';
import 'stores/theme_store.dart';
import 'screens/profile/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // For web platform, we need to initialize FFI
  if (kIsWeb) {
    _initializeWebDatabase();
  }
  // For mobile platforms, the default sqflite implementation is used
  
  runApp(const ExpenseTrackerApp());
}

void _initializeWebDatabase() {
  // Only import and use FFI for web platform
  try {
    // We'll use a conditional import approach for web
    // This code will only be executed on web platforms
    debugPrint('Web platform detected, FFI initialization skipped');
  } catch (e) {
    debugPrint('Failed to initialize database for web: $e');
  }
}

/// Main application widget
class ExpenseTrackerApp extends StatefulWidget {
  const ExpenseTrackerApp({super.key});

  @override
  State<ExpenseTrackerApp> createState() => _ExpenseTrackerAppState();
}

class _ExpenseTrackerAppState extends State<ExpenseTrackerApp> {
  final _themeStore = ThemeStore();

  @override
  void initState() {
    super.initState();
    _themeStore.initializeTheme();
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _themeStore.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const MainScreen(),
          routes: {
            '/main': (context) => const MainScreen(),
          },
        );
      },
    );
  }
}
