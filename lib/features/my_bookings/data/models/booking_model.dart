class BookingModel {
  int? id;
  int? propertyId;
  String? propertyTitle;
  int? customerId;
  String? customerName;
  String? contactPhone;
  String? checkInDate;
  String? checkOutDate;
  String? notes;
  String? status;
  String? createdAt;
  dynamic totalPrice;

  BookingModel({
    this.id,
    this.propertyId,
    this.propertyTitle,
    this.customerId,
    this.customerName,
    this.contactPhone,
    this.checkInDate,
    this.checkOutDate,
    this.notes,
    this.status,
    this.createdAt,
    this.totalPrice,
  });

  BookingModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    propertyId = json["propertyId"];
    propertyTitle = json["propertyTitle"];
    customerId = json["customerId"];
    customerName = json["customerName"];
    contactPhone = json["contactPhone"];
    checkInDate = json["checkInDate"];
    checkOutDate = json["checkOutDate"];
    notes = json["notes"];
    status = json["status"];
    createdAt = json["createdAt"];
    totalPrice = json["totalPrice"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["propertyId"] = propertyId;
    data["propertyTitle"] = propertyTitle;
    data["customerId"] = customerId;
    data["customerName"] = customerName;
    data["contactPhone"] = contactPhone;
    data["checkInDate"] = checkInDate;
    data["checkOutDate"] = checkOutDate;
    data["notes"] = notes;
    data["status"] = status;
    data["createdAt"] = createdAt;
    data["totalPrice"] = totalPrice;
    return data;
  }
}
