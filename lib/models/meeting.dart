class Meeting {
  final int id;
  final String meetingTitle;
  final String meetingType;
  final DateTime meetingDate;
  final String? meetingTime;
  final String? venue;
  final String? description;
  final String status;
  
  Meeting({
    required this.id,
    required this.meetingTitle,
    required this.meetingType,
    required this.meetingDate,
    this.meetingTime,
    this.venue,
    this.description,
    required this.status,
  });
  
  factory Meeting.fromJson(Map<String, dynamic> json) {
    return Meeting(
      id: json['id'] ?? 0,
      meetingTitle: json['meeting_title'] ?? '',
      meetingType: json['meeting_type'] ?? 'general',
      meetingDate: DateTime.tryParse(json['meeting_date'] ?? '') ?? DateTime.now(),
      meetingTime: json['meeting_time'],
      venue: json['venue'],
      description: json['description'],
      status: json['status'] ?? 'scheduled',
    );
  }
  
  String get formattedDate {
    return '${meetingDate.day}/${meetingDate.month}/${meetingDate.year}';
  }
  
  bool get isUpcoming => meetingDate.isAfter(DateTime.now()) && status == 'scheduled';
  bool get isCompleted => status == 'completed';
}
