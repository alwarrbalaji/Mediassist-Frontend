import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../services/api_service.dart';
import '../utils/constants.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  bool isLoading = false;
  String? error;
  String? token;
  String? userName;
  String? userEmail;

  bool get isLoggedIn => token != null;

  // Called on app start — check if token exists
  Future<void> loadToken() async {
    token     = await _storage.read(key: AppConstants.tokenKey);
    userName  = await _storage.read(key: AppConstants.userNameKey);
    userEmail = await _storage.read(key: AppConstants.userEmailKey);
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    isLoading = true; error = null; notifyListeners();
    try {
      final data = await _api.login(email: email, password: password);
      await _saveSession(data);
      return true;
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      isLoading = false; notifyListeners();
    }
  }

  Future<bool> register(String fullName, String email, String password) async {
    isLoading = true; error = null; notifyListeners();
    try {
      final data = await _api.register(email: email, password: password, fullName: fullName);
      await _saveSession(data);
      return true;
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      isLoading = false; notifyListeners();
    }
  }

  Future<void> logout() async {
    await _storage.deleteAll();
    token = null; userName = null; userEmail = null;
    notifyListeners();
  }

  Future<void> _saveSession(Map<String, dynamic> data) async {
    token     = data['token'];
    userName  = data['fullName'];
    userEmail = data['email'];
    await _storage.write(key: AppConstants.tokenKey,    value: token);
    await _storage.write(key: AppConstants.userNameKey,  value: userName);
    await _storage.write(key: AppConstants.userEmailKey, value: userEmail);
  }
}
