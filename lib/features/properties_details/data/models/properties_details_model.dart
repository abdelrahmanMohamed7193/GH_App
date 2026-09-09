class PropertiesDetailsModel {
  final int? id;
  final String? title;
  final String? description;
  final String? category;
  final String? status;
  final double? price;
  final String? city;
  final String? address;
  final double? areaInMeters;
  final String? createdAt;
  final List<String>? imageUrls;
  final String? listingType;
  final double? offerPercentage;
  final bool? hasOffer;
  final double? latitude;
  final double? longitude;
  final int? bedroomsCount;
  final int? nightsMinStay;
  final String? academicTermDuration;
  final int? seatsCapacity;
  final bool? isBooked;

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
  });

  factory PropertiesDetailsModel.fromJson(Map<String, dynamic> json) {
    return PropertiesDetailsModel(
      id: json["id"] as int?,
      title: json["title"] as String?,
      description: json["description"] as String?,
      category: json["category"] as String?,
      status: json["status"] as String?,
      price: _toDouble(json["price"]),
      city: json["city"] as String?,
      address: json["address"] as String?,
      areaInMeters: _toDouble(json["areaInMeters"]),
      createdAt: json["createdAt"] as String?,
      imageUrls: json["imageUrls"] == null
          ? []
          : List<String>.from(json["imageUrls"]),
      listingType: json["listingType"] as String?,
      offerPercentage: _toDouble(json["offerPercentage"]),
      hasOffer: json["hasOffer"] as bool? ?? false,
      latitude: _toDouble(json["latitude"]),
      longitude: _toDouble(json["longitude"]),
      bedroomsCount: json["bedroomsCount"] as int?,
      nightsMinStay: json["nightsMinStay"] as int?,
      academicTermDuration: json["academicTermDuration"]?.toString(),
      seatsCapacity: json["seatsCapacity"] as int?,
      isBooked:
          json["isBooked"] ?? json["is_booked"] ?? json["booked"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "category": category,
      "status": status,
      "price": price,
      "city": city,
      "address": address,
      "areaInMeters": areaInMeters,
      "createdAt": createdAt,
      "imageUrls": imageUrls,
      "listingType": listingType,
      "offerPercentage": offerPercentage,
      "hasOffer": hasOffer,
      "latitude": latitude,
      "longitude": longitude,
      "bedroomsCount": bedroomsCount,
      "nightsMinStay": nightsMinStay,
      "academicTermDuration": academicTermDuration,
      "seatsCapacity": seatsCapacity,
      "isBooked": isBooked,
    };
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }
}
