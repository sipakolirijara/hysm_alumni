import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meeting.dart';
import '../utils/constants.dart';

class MeetingProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  
  List<Meeting> _meetings = [];
  bool _isLoading = false;
  String? _error;
  
  List<Meeting> get meetings => _meetings;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  List<Meeting> get upcomingMeetings {
    return _meetings.where((m) => m.isUpcoming).toList()
      ..sort((a, b) => a.meetingDate.compareTo(b.meetingDate));
  }
  
  List<Meeting> get pastMeetings {
    return _meetings.where((m) => !m.isUpcoming).toList()
      ..sort((a, b) => b.meetingDate.compareTo(a.meetingDate));
  }
  
  Future<void> fetchMeetings() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await _api.get(Constants.meetings);
      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        _meetings = data.map((json) => Meeting.fromJson(json)).toList();
        _error = null;
      } else {
        _error = response.data['message'] ?? 'Failed to load meetings';
      }
    } catch (e) {
      _error = e.toString();
    }
    
    _isLoading = false;
    notifyListeners();
  }
}
