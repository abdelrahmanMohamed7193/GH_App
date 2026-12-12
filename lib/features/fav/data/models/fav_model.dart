
class FavModel {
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
  String? phoneNumber1;
  String? phoneNumber2;
  String? googleMapsLink;

  FavModel({this.id, this.title, this.description, this.category, this.status, this.price, this.city, this.address, this.areaInMeters, this.createdAt, this.imageUrls, this.listingType, this.offerPercentage, this.hasOffer, this.phoneNumber1, this.phoneNumber2, this.googleMapsLink});

  FavModel.fromJson(Map<String, dynamic> json) {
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
    imageUrls = json["imageUrls"] == null ? null : List<String>.from(json["imageUrls"]);
    listingType = json["listingType"];
    offerPercentage = json["offerPercentage"];
    hasOffer = json["hasOffer"] ?? false;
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
    if(imageUrls != null) {
      data["imageUrls"] = imageUrls;
    }
    data["listingType"] = listingType;
    data["offerPercentage"] = offerPercentage;
    data["hasOffer"] = hasOffer;
    data["phoneNumber1"] = phoneNumber1;
    data["phoneNumber2"] = phoneNumber2;
    data["googleMapsLink"] = googleMapsLink;
    return data;
  }
}