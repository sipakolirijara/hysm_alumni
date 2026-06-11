class User {
  final int id;
  final String? memberNo;
  final int roleId;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String fullName;
  final String? email;
  final String phone;
  final String? profilePhoto;
  final String? gender;
  final String status;
  
  User({
    required this.id,
    this.memberNo,
    required this.roleId,
    required this.firstName,
    this.middleName,
    required this.lastName,
    required this.fullName,
    this.email,
    required this.phone,
    this.profilePhoto,
    this.gender,
    required this.status,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      memberNo: json['member_no'],
      roleId: json['role_id'] ?? 0,
      firstName: json['first_name'] ?? '',
      middleName: json['middle_name'],
      lastName: json['last_name'] ?? '',
      fullName: json['full_name'] ?? '',
      email: json['email'],
      phone: json['phone'] ?? '',
      profilePhoto: json['profile_photo'],
      gender: json['gender'],
      status: json['status'] ?? 'inactive',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'member_no': memberNo,
      'role_id': roleId,
      'first_name': firstName,
      'middle_name': middleName,
      'last_name': lastName,
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'profile_photo': profilePhoto,
      'gender': gender,
      'status': status,
    };
  }
}
