import 'package:mobx/mobx.dart';
import '../models/user.dart';
import '../services/database_service.dart';
import '../services/secure_storage_service.dart';

part 'auth_store.g.dart';

/// MobX store for managing authentication state and user data
class AuthStore = _AuthStore with _$AuthStore;

abstract class _AuthStore with Store {
  final DatabaseService _databaseService = DatabaseService();

  @observable
  User? currentUser;

  @observable
  bool isLoading = false;

  @observable
  bool isLoggedIn = false;

  @observable
  String? errorMessage;

  @computed
  String get userDisplayName => currentUser?.name ?? 'Guest';

  @computed
  String get userEmail => currentUser?.email ?? '';

  final SecureStorageService _secureStorage = SecureStorageService();

  @action
  Future<void> initializeAuth() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      final userId = await _secureStorage.readString('current_user_id');
      
      if (userId != null) {
        final user = await _databaseService.getUserById(userId);
        if (user != null) {
          currentUser = user;
          isLoggedIn = true;
        }
      }
    } catch (e) {
      errorMessage = 'Failed to initialize authentication: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // Simple validation - in a real app, you'd validate against a server
      if (email.isEmpty || password.isEmpty) {
        errorMessage = 'Please enter both email and password';
        return false;
      }
      
      // Check if user exists in local database
      final user = await _databaseService.getUserByEmail(email);
      if (user == null) {
        errorMessage = 'User not found. Please register first.';
        return false;
      }
      
      // Update last login time
      final updatedUser = user.copyWith(lastLoginAt: DateTime.now());
      await _databaseService.updateUser(updatedUser);
      
      currentUser = updatedUser;
      isLoggedIn = true;
      
      // Save user ID to secure storage
      await _secureStorage.writeString('current_user_id', user.id);
      
      return true;
    } catch (e) {
      errorMessage = 'Login failed: $e';
      return false;
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<bool> register(String email, String password, String name) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // Simple validation
      if (email.isEmpty || password.isEmpty || name.isEmpty) {
        errorMessage = 'Please fill in all fields';
        return false;
      }
      
      if (password.length < 6) {
        errorMessage = 'Password must be at least 6 characters long';
        return false;
      }
      
      // Check if user already exists
      final existingUser = await _databaseService.getUserByEmail(email);
      if (existingUser != null) {
        errorMessage = 'User with this email already exists';
        return false;
      }
      
      // Create new user
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: name,
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );
      
      await _databaseService.insertUser(user);
      
      currentUser = user;
      isLoggedIn = true;
      
      // Save user ID to secure storage
      await _secureStorage.writeString('current_user_id', user.id);
      
      // Store password securely (in a real app, you'd store a hashed version)
      await _secureStorage.writeString('user_${user.id}_password', password);
      
      return true;
    } catch (e) {
      errorMessage = 'Registration failed: $e';
      return false;
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> logout() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // Clear user data
      currentUser = null;
      isLoggedIn = false;
      
      // Clear secure storage
      await _secureStorage.delete('current_user_id');
    } catch (e) {
      errorMessage = 'Logout failed: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> updateUserProfile(String name, double? monthlyBudget) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      if (currentUser != null) {
        final updatedUser = currentUser!.copyWith(
          name: name,
          monthlyBudget: monthlyBudget,
        );
        
        await _databaseService.updateUser(updatedUser);
        currentUser = updatedUser;
      }
    } catch (e) {
      errorMessage = 'Failed to update profile: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  void clearError() {
    errorMessage = null;
  }
}
