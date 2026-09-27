
class CompanyFormationRequestModel {
  int? id;
  int? userId;
  String? customerName;
  String? customerEmail;
  String? companyName;
  String? phoneNumber;
  String? companyType;
  bool? hasOffice;
  String? notes;
  String? status;
  String? createdAt;

  CompanyFormationRequestModel({this.id, this.userId, this.customerName, this.customerEmail, this.companyName, this.phoneNumber, this.companyType, this.hasOffice, this.notes, this.status, this.createdAt});

  CompanyFormationRequestModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    userId = json["userId"];
    customerName = json["customerName"];
    customerEmail = json["customerEmail"];
    companyName = json["companyName"];
    phoneNumber = json["phoneNumber"];
    companyType = json["companyType"];
    hasOffice = json["hasOffice"];
    notes = json["notes"];
    status = json["status"];
    createdAt = json["createdAt"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["userId"] = userId;
    _data["customerName"] = customerName;
    _data["customerEmail"] = customerEmail;
    _data["companyName"] = companyName;
    _data["phoneNumber"] = phoneNumber;
    _data["companyType"] = companyType;
    _data["hasOffice"] = hasOffice;
    _data["notes"] = notes;
    _data["status"] = status;
    _data["createdAt"] = createdAt;
    return _data;
  }
}