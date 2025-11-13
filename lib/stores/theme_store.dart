import 'package:mobx/mobx.dart';
import '../services/secure_storage_service.dart';

part 'theme_store.g.dart';

/// MobX store for managing app theme
class ThemeStore = _ThemeStore with _$ThemeStore;

abstract class _ThemeStore with Store {
  @observable
  bool isDarkMode = false;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  final SecureStorageService _secureStorage = SecureStorageService();

  @action
  Future<void> initializeTheme() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      final darkModeStr = await _secureStorage.readString('is_dark_mode');
      isDarkMode = darkModeStr == 'true';
    } catch (e) {
      errorMessage = 'Failed to load theme preference: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> toggleTheme() async {
    try {
      errorMessage = null;
      
      // Immediately update the theme
      isDarkMode = !isDarkMode;
      
      // Save to secure storage in background
      await _secureStorage.writeString('is_dark_mode', isDarkMode.toString());
    } catch (e) {
      errorMessage = 'Failed to save theme preference: $e';
    }
  }

  @action
  void setDarkMode(bool darkMode) {
    isDarkMode = darkMode;
  }

  @action
  void clearError() {
    errorMessage = null;
  }
}
