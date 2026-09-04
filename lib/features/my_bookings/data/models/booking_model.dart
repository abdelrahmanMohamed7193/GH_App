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
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["propertyId"] = propertyId;
    _data["propertyTitle"] = propertyTitle;
    _data["customerId"] = customerId;
    _data["customerName"] = customerName;
    _data["contactPhone"] = contactPhone;
    _data["checkInDate"] = checkInDate;
    _data["checkOutDate"] = checkOutDate;
    _data["notes"] = notes;
    _data["status"] = status;
    _data["createdAt"] = createdAt;
    _data["totalPrice"] = totalPrice;
    return _data;
  }
}
