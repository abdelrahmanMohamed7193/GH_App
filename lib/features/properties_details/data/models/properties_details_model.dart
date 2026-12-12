class PropertiesDetailsModel {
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
  List<String>? imageUrls;
  String? listingType;
  dynamic offerPercentage;
  bool? hasOffer;
  dynamic latitude;
  dynamic longitude;
  dynamic bedroomsCount;
  dynamic nightsMinStay;
  String? academicTermDuration;
  int? seatsCapacity;
  bool? isBooked;
  String? myBookingStatus;
  int? myBookingId;
  String? pricingType;
  dynamic amenities;
  dynamic genderType;
  dynamic roomType;
  dynamic nearestUniversity;
  dynamic hotelRoomType;
  dynamic capacity;
  dynamic workspaceCategory;
  dynamic bathroomsCount;
  String? phoneNumber1;
  String? phoneNumber2;
  String? googleMapsLink;

  PropertiesDetailsModel({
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
    this.imageUrls,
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
    this.myBookingStatus,
    this.myBookingId,
    this.pricingType,
    this.amenities,
    this.genderType,
    this.roomType,
    this.nearestUniversity,
    this.hotelRoomType,
    this.capacity,
    this.workspaceCategory,
    this.bathroomsCount,
    this.phoneNumber1,
    this.phoneNumber2,
    this.googleMapsLink,
  });

  PropertiesDetailsModel.fromJson(Map<String, dynamic> json) {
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
    imageUrls = json["imageUrls"] == null
        ? null
        : List<String>.from(json["imageUrls"]);
    listingType = json["listingType"];
    offerPercentage = json["offerPercentage"];
    hasOffer = json["hasOffer"];
    latitude = json["latitude"];
    longitude = json["longitude"];
    bedroomsCount = json["bedroomsCount"];
    nightsMinStay = json["nightsMinStay"];
    academicTermDuration = json["academicTermDuration"];
    seatsCapacity = json["seatsCapacity"];
    isBooked = json["isBooked"];
    myBookingStatus = json["myBookingStatus"]?.toString();
    myBookingId = _parseInt(json["myBookingId"] ?? json["bookingId"]);
    pricingType = json["pricingType"];
    amenities = json["amenities"];
    genderType = json["genderType"];
    roomType = json["roomType"];
    nearestUniversity = json["nearestUniversity"];
    hotelRoomType = json["hotelRoomType"];
    capacity = json["capacity"];
    workspaceCategory = json["workspaceCategory"];
    bathroomsCount = json["bathroomsCount"];
    phoneNumber1 = json["phoneNumber1"];
    phoneNumber2 = json["phoneNumber2"];
    googleMapsLink = json["googleMapsLink"];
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
    if (imageUrls != null) {
      data["imageUrls"] = imageUrls;
    }
    data["listingType"] = listingType;
    data["offerPercentage"] = offerPercentage;
    data["hasOffer"] = hasOffer;
    data["latitude"] = latitude;
    data["longitude"] = longitude;
    data["bedroomsCount"] = bedroomsCount;
    data["nightsMinStay"] = nightsMinStay;
    data["academicTermDuration"] = academicTermDuration;
    data["seatsCapacity"] = seatsCapacity;
    data["isBooked"] = isBooked;
    data["myBookingStatus"] = myBookingStatus;
    data["myBookingId"] = myBookingId;
    data["pricingType"] = pricingType;
    data["amenities"] = amenities;
    data["genderType"] = genderType;
    data["roomType"] = roomType;
    data["nearestUniversity"] = nearestUniversity;
    data["hotelRoomType"] = hotelRoomType;
    data["capacity"] = capacity;
    data["workspaceCategory"] = workspaceCategory;
    data["bathroomsCount"] = bathroomsCount;
    data["phoneNumber1"] = phoneNumber1;
    data["phoneNumber2"] = phoneNumber2;
    data["googleMapsLink"] = googleMapsLink;
    return data;
  }

  /// User-specific active booking (Pending/Confirmed). Not a property-level flag.
  bool get hasActiveUserBooking {
    final status = myBookingStatus?.trim().toLowerCase();
    if (status == null || status.isEmpty || status == 'null') return false;
    return status == 'pending' || status == 'confirmed';
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }
}
