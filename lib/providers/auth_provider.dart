import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../services/api_service.dart';
import '../models/user.dart';
import '../utils/constants.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  final _storage = const FlutterSecureStorage();
  
  User? _user;
  bool _isLoading = false;
  String? _error;
  
  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;
  
  AuthProvider() {
    _init();
    _api.init();
  }
  
  Future<void> _init() async {
    await checkAuthStatus();
  }
  
  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final userData = await _storage.read(key: 'user_data');
      if (userData != null) {
        final Map<String, dynamic> userMap = Map<String, dynamic>.from(
          (userData as Map?) ?? {}
        );
        _user = User.fromJson(userMap);
      }
      
      // Verify session with server
      final response = await _api.get(Constants.verify);
      if (response.statusCode == 200 && response.data['success'] == true) {
        _user = User.fromJson(response.data['data']);
        await _storage.write(key: 'user_data', value: response.data['data'].toString());
      } else {
        await logout();
      }
    } catch (e) {
      _user = null;
    }
    
    _isLoading = false;
    notifyListeners();
  }
  
  Future<bool> login(String identifier, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final response = await _api.post(Constants.login, data: {
        'identifier': identifier,
        'password': password,
      });
      
      if (response.statusCode == 200 && response.data['success'] == true) {
        _user = User.fromJson(response.data['user']);
        await _storage.write(key: 'session_token', value: response.data['token']);
        await _storage.write(key: 'user_data', value: response.data['user'].toString());
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response.data['message'] ?? 'Login failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  Future<void> logout() async {
    try {
      await _api.post(Constants.logout);
    } catch (e) {
      // Ignore logout errors
    }
    
    await _storage.delete(key: 'session_token');
    await _storage.delete(key: 'user_data');
    _user = null;
    notifyListeners();
  }
}
