import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/contribution.dart';
import '../utils/constants.dart';

class ContributionProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  
  List<Contribution> _contributions = [];
  bool _isLoading = false;
  String? _error;
  
  List<Contribution> get contributions => _contributions;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  double get totalDue => _contributions.fold(0, (sum, c) => sum + c.amountDue);
  double get totalPaid => _contributions.fold(0, (sum, c) => sum + c.amountPaid);
  double get outstandingBalance => totalDue - totalPaid;
  
  Future<void> fetchContributions() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await _api.get(Constants.contributions);
      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        _contributions = data.map((json) => Contribution.fromJson(json)).toList();
        _error = null;
      } else {
        _error = response.data['message'] ?? 'Failed to load contributions';
      }
    } catch (e) {
      _error = e.toString();
    }
    
    _isLoading = false;
    notifyListeners();
  }
}
