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

  CompanyFormationRequestModel({
    this.id,
    this.userId,
    this.customerName,
    this.customerEmail,
    this.companyName,
    this.phoneNumber,
    this.companyType,
    this.hasOffice,
    this.notes,
    this.status,
    this.createdAt,
  });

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
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["userId"] = userId;
    data["customerName"] = customerName;
    data["customerEmail"] = customerEmail;
    data["companyName"] = companyName;
    data["phoneNumber"] = phoneNumber;
    data["companyType"] = companyType;
    data["hasOffice"] = hasOffice;
    data["notes"] = notes;
    data["status"] = status;
    data["createdAt"] = createdAt;
    return data;
  }
}
