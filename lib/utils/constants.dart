class Constants {
  // TODO: Replace with your actual server URL
  static const String baseUrl = 'https://your-domain.com/alumni/';
  static const String apiBaseUrl = '${baseUrl}api/';
  
  // API Endpoints
  static const String login = '${apiBaseUrl}auth.php?action=login';
  static const String logout = '${apiBaseUrl}auth.php?action=logout';
  static const String verify = '${apiBaseUrl}auth.php?action=verify';
  static const String users = '${apiBaseUrl}users.php';
  static const String profile = '${apiBaseUrl}users.php?action=profile';
  static const String contributions = '${apiBaseUrl}finance.php?action=contributions';
  static const String submitPayment = '${apiBaseUrl}finance.php?action=submit';
  static const String meetings = '${apiBaseUrl}meetings.php';
  static const String announcements = '${apiBaseUrl}announcements.php';
  static const String members = '${apiBaseUrl}users.php?action=list';
  
  // Payment statuses
  static const String paymentStatusPaid = 'paid';
  static const String paymentStatusPartial = 'partial';
  static const String paymentStatusUnpaid = 'unpaid';
  static const String paymentStatusPending = 'pending';
  
  // Verification statuses
  static const String verificationApproved = 'approved';
  static const String verificationRejected = 'rejected';
  static const String verificationPending = 'pending';
}
