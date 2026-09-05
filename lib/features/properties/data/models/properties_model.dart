class PropertiesModel {
  List<Items>? items;
  int? totalCount;
  int? pageNumber;
  int? pageSize;
  int? totalPages;

  PropertiesModel({this.items, this.totalCount, this.pageNumber, this.pageSize, this.totalPages});

  PropertiesModel.fromJson(Map<String, dynamic> json) {
    items = json["items"] == null ? null : (json["items"] as List).map((e) => Items.fromJson(e)).toList();
    totalCount = json["totalCount"];
    pageNumber = json["pageNumber"];
    pageSize = json["pageSize"];
    totalPages = json["totalPages"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(items != null) {
      _data["items"] = items?.map((e) => e.toJson()).toList();
    }
    _data["totalCount"] = totalCount;
    _data["pageNumber"] = pageNumber;
    _data["pageSize"] = pageSize;
    _data["totalPages"] = totalPages;
    return _data;
  }
}

class Items {
  int? id;
  String? title;
  String? description;
  String? category;
  String? status;
  dynamic price;
  String? city;
  String? address;
  dynamic areaInMeters;
  String? createdAt;
  String? listingType;
  dynamic offerPercentage;
  dynamic longitude;
  dynamic latitude;
  List<dynamic>? imageUrls;

  Items({this.id, this.title, this.description, this.category, this.status, this.price, this.city, this.address, this.areaInMeters, this.createdAt,
    this.listingType, this.offerPercentage,this.latitude,this.longitude,
    this.imageUrls});

  Items.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    description = json["description"];
    category = json["category"];
    status = json["status"];
    price = json["price"];
    city = json["city"];
    address = json["address"];
    areaInMeters = json["areaInMeters"];
    createdAt = json["createdAt"];
    longitude = json["longitude"];
    latitude = json["latitude"];
    offerPercentage = json["offerPercentage"];
    listingType = json["listingType"];
    imageUrls = json["imageUrls"] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["title"] = title;
    _data["description"] = description;
    _data["category"] = category;
    _data["status"] = status;
    _data["price"] = price;
    _data["city"] = city;
    _data["address"] = address;
    _data["areaInMeters"] = areaInMeters;
    _data["createdAt"] = createdAt;
    _data["listingType"] = listingType;
    _data["longitude"] = longitude;
    _data["latitude"] = latitude;
    _data["offerPercentage"] = offerPercentage;
    if(imageUrls != null) {
      _data["imageUrls"] = imageUrls;
    }
    return _data;
  }
}