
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

  FavModel({this.id, this.title, this.description, this.category, this.status, this.price, this.city, this.address, this.areaInMeters, this.createdAt, this.imageUrls, this.listingType, this.offerPercentage, this.hasOffer});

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
    if(imageUrls != null) {
      _data["imageUrls"] = imageUrls;
    }
    _data["listingType"] = listingType;
    _data["offerPercentage"] = offerPercentage;
    _data["hasOffer"] = hasOffer;
    return _data;
  }
}