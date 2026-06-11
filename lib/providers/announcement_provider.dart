import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/announcement.dart';
import '../utils/constants.dart';

class AnnouncementProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  
  List<Announcement> _announcements = [];
  bool _isLoading = false;
  String? _error;
  
  List<Announcement> get announcements => _announcements;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  Future<void> fetchAnnouncements() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await _api.get(Constants.announcements);
      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        _announcements = data
            .map((json) => Announcement.fromJson(json))
            .where((a) => a.isActive)
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        _error = null;
      } else {
        _error = response.data['message'] ?? 'Failed to load announcements';
      }
    } catch (e) {
      _error = e.toString();
    }
    
    _isLoading = false;
    notifyListeners();
  }
}
