class Announcement {
  final int id;
  final String title;
  final String message;
  final String visibility;
  final DateTime? publishDate;
  final DateTime? expiryDate;
  final DateTime createdAt;
  
  Announcement({
    required this.id,
    required this.title,
    required this.message,
    required this.visibility,
    this.publishDate,
    this.expiryDate,
    required this.createdAt,
  });
  
  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      visibility: json['visibility'] ?? 'all',
      publishDate: json['publish_date'] != null ? DateTime.tryParse(json['publish_date']) : null,
      expiryDate: json['expiry_date'] != null ? DateTime.tryParse(json['expiry_date']) : null,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
    );
  }
  
  bool get isActive {
    final now = DateTime.now();
    if (publishDate != null && now.isBefore(publishDate!)) return false;
    if (expiryDate != null && now.isAfter(expiryDate!)) return false;
    return true;
  }
}
