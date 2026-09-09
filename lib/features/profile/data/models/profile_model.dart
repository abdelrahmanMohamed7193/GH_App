class ProfileModel {
  final int? id;
  final String? fullName;
  final String? email;
  final String? role;
  final String? createdAt;

  ProfileModel({this.id, this.fullName, this.email, this.role, this.createdAt});

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as int?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      createdAt: json['createdAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'role': role,
      'createdAt': createdAt,
    };
  }
}
