class LoginModel {
  int? userId;
  String? fullName;
  String? token;
  String? email;
  String? role;

  LoginModel({this.userId, this.fullName, this.token, this.email, this.role});

  LoginModel.fromJson(Map<String, dynamic> json) {
    userId = json["userId"];
    fullName = json["fullName"];
    token = json["token"];
    email = json["email"];
    role = json["role"];
  }
}
