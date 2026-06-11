class Contribution {
  final int id;
  final int userId;
  final int periodId;
  final double amountDue;
  final double amountPaid;
  final double balance;
  final String paymentStatus;
  final String? periodName;
  final int monthNumber;
  final int year;
  final DateTime dueDate;
  
  Contribution({
    required this.id,
    required this.userId,
    required this.periodId,
    required this.amountDue,
    required this.amountPaid,
    required this.balance,
    required this.paymentStatus,
    this.periodName,
    required this.monthNumber,
    required this.year,
    required this.dueDate,
  });
  
  factory Contribution.fromJson(Map<String, dynamic> json) {
    return Contribution(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      periodId: json['period_id'] ?? 0,
      amountDue: double.tryParse(json['amount_due']?.toString() ?? '0') ?? 0,
      amountPaid: double.tryParse(json['amount_paid']?.toString() ?? '0') ?? 0,
      balance: double.tryParse(json['balance']?.toString() ?? '0') ?? 0,
      paymentStatus: json['payment_status'] ?? 'unpaid',
      periodName: json['period_name'],
      monthNumber: json['month_number'] ?? 0,
      year: json['year'] ?? 0,
      dueDate: DateTime.tryParse(json['due_date'] ?? '') ?? DateTime.now(),
    );
  }
  
  bool get isPaid => paymentStatus == 'paid';
  bool get isPartial => paymentStatus == 'partial';
  bool get isUnpaid => paymentStatus == 'unpaid';
  bool get isOverdue => !isPaid && dueDate.isBefore(DateTime.now());
  
  double get progressPercentage => (amountPaid / amountDue) * 100;
}
