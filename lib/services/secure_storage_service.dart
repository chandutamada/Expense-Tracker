import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service class for handling secure storage operations
/// Uses flutter_secure_storage on mobile and shared_preferences as fallback on web
class SecureStorageService {
  static final SecureStorageService _instance = SecureStorageService._internal();
  final FlutterSecureStorage? _secureStorage = !kIsWeb ? const FlutterSecureStorage() : null;
  SharedPreferences? _sharedPrefs;

  factory SecureStorageService() {
    return _instance;
  }

  SecureStorageService._internal() {
    _initializeStorage();
  }

  Future<void> _initializeStorage() async {
    if (kIsWeb) {
      _sharedPrefs = await SharedPreferences.getInstance();
    }
  }

  /// Stores a string value securely
  Future<void> writeString(String key, String value) async {
    try {
      if (kIsWeb) {
        await _sharedPrefs?.setString(key, value);
      } else {
        await _secureStorage?.write(key: key, value: value);
      }
    } catch (e) {
      debugPrint('Failed to write to storage: $e');
      // Don't throw to prevent app crashes
    }
  }

  /// Retrieves a string value from secure storage
  Future<String?> readString(String key) async {
    try {
      if (kIsWeb) {
        return _sharedPrefs?.getString(key);
      } else {
        return await _secureStorage?.read(key: key);
      }
    } catch (e) {
      debugPrint('Failed to read from storage: $e');
      return null;
    }
  }

  /// Stores an object value securely by converting it to JSON
  Future<void> writeObject(String key, Map<String, dynamic> value) async {
    try {
      final jsonString = jsonEncode(value);
      await writeString(key, jsonString);
    } catch (e) {
      debugPrint('Failed to write object to storage: $e');
    }
  }

  /// Retrieves an object value from secure storage
  Future<Map<String, dynamic>?> readObject(String key) async {
    try {
      final jsonString = await readString(key);
      if (jsonString == null) return null;
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      debugPrint('Failed to read object from storage: $e');
      return null;
    }
  }

  /// Delete all stored data for a specific key
  Future<void> delete(String key) async {
    try {
      if (kIsWeb) {
        await _sharedPrefs?.remove(key);
      } else {
        await _secureStorage?.delete(key: key);
      }
    } catch (e) {
      debugPrint('Failed to delete from storage: $e');
    }
  }

  /// Checks if a key exists in secure storage
  Future<bool> containsKey(String key) async {
    try {
      if (kIsWeb) {
        return _sharedPrefs?.containsKey(key) ?? false;
      } else {
        return await _secureStorage?.containsKey(key: key) ?? false;
      }
    } catch (e) {
      debugPrint('Failed to check key in storage: $e');
      return false;
    }
  }

  /// Clears all values from secure storage
  Future<void> deleteAll() async {
    try {
      if (kIsWeb) {
        await _sharedPrefs?.clear();
      } else {
        await _secureStorage?.deleteAll();
      }
    } catch (e) {
      debugPrint('Failed to clear storage: $e');
    }
  }
}