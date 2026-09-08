class PropertiesModel {
  List<Items>? items;
  int? totalCount;
  int? pageNumber;
  int? pageSize;
  int? totalPages;

  PropertiesModel({
    this.items,
    this.totalCount,
    this.pageNumber,
    this.pageSize,
    this.totalPages,
  });

  PropertiesModel.fromJson(Map<String, dynamic> json) {
    items = json["items"] == null
        ? null
        : (json["items"] as List).map((e) => Items.fromJson(e)).toList();
    totalCount = json["totalCount"];
    pageNumber = json["pageNumber"];
    pageSize = json["pageSize"];
    totalPages = json["totalPages"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (items != null) {
      data["items"] = items?.map((e) => e.toJson()).toList();
    }
    data["totalCount"] = totalCount;
    data["pageNumber"] = pageNumber;
    data["pageSize"] = pageSize;
    data["totalPages"] = totalPages;
    return data;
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
  bool? hasOffer;
  dynamic longitude;
  dynamic latitude;
  int? bedroomsCount;
  int? nightsMinStay;
  int? academicTermDuration;
  int? seatsCapacity;
  bool? isBooked;
  List<dynamic>? imageUrls;

  Items({
    this.id,
    this.title,
    this.description,
    this.category,
    this.status,
    this.price,
    this.city,
    this.address,
    this.areaInMeters,
    this.createdAt,
    this.listingType,
    this.offerPercentage,
    this.hasOffer,
    this.latitude,
    this.longitude,
    this.bedroomsCount,
    this.nightsMinStay,
    this.academicTermDuration,
    this.seatsCapacity,
    this.isBooked,
    this.imageUrls,
  });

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
    listingType = json["listingType"];
    offerPercentage = json["offerPercentage"];
    hasOffer = json["hasOffer"] as bool? ?? false;
    longitude = json["longitude"];
    latitude = json["latitude"];
    bedroomsCount = json["bedroomsCount"] as int? ?? 0;
    nightsMinStay = json["nightsMinStay"] as int?;
    academicTermDuration = json["academicTermDuration"] as int?;
    seatsCapacity = json["seatsCapacity"] as int?;
    isBooked = json["isBooked"] as bool? ?? false;
    imageUrls = json["imageUrls"] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["title"] = title;
    data["description"] = description;
    data["category"] = category;
    data["status"] = status;
    data["price"] = price;
    data["city"] = city;
    data["address"] = address;
    data["areaInMeters"] = areaInMeters;
    data["createdAt"] = createdAt;
    data["listingType"] = listingType;
    data["offerPercentage"] = offerPercentage;
    data["hasOffer"] = hasOffer;
    data["longitude"] = longitude;
    data["latitude"] = latitude;
    data["bedroomsCount"] = bedroomsCount;
    data["nightsMinStay"] = nightsMinStay;
    data["academicTermDuration"] = academicTermDuration;
    data["seatsCapacity"] = seatsCapacity;
    data["isBooked"] = isBooked;
    if (imageUrls != null) {
      data["imageUrls"] = imageUrls;
    }
    return data;
  }
}