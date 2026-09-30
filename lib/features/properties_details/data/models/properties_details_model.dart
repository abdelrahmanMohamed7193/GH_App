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
    if (imageUrls != null) {
      _data["imageUrls"] = imageUrls;
    }
    _data["listingType"] = listingType;
    _data["offerPercentage"] = offerPercentage;
    _data["hasOffer"] = hasOffer;
    _data["latitude"] = latitude;
    _data["longitude"] = longitude;
    _data["bedroomsCount"] = bedroomsCount;
    _data["nightsMinStay"] = nightsMinStay;
    _data["academicTermDuration"] = academicTermDuration;
    _data["seatsCapacity"] = seatsCapacity;
    _data["isBooked"] = isBooked;
    _data["myBookingStatus"] = myBookingStatus;
    _data["myBookingId"] = myBookingId;
    _data["pricingType"] = pricingType;
    _data["amenities"] = amenities;
    _data["genderType"] = genderType;
    _data["roomType"] = roomType;
    _data["nearestUniversity"] = nearestUniversity;
    _data["hotelRoomType"] = hotelRoomType;
    _data["capacity"] = capacity;
    _data["workspaceCategory"] = workspaceCategory;
    _data["bathroomsCount"] = bathroomsCount;
    _data["phoneNumber1"] = phoneNumber1;
    _data["phoneNumber2"] = phoneNumber2;
    _data["googleMapsLink"] = googleMapsLink;
    return _data;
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
