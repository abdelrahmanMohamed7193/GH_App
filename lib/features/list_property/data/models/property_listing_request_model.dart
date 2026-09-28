class PropertyListingRequestModel {
  String? title;
  String? description;
  String? category;
  String? status;
  dynamic price;
  String? city;
  String? address;
  dynamic areaInMeters;
  String? listingType;
  dynamic offerPercentage;
  bool? hasOffer;
  int? bedroomsCount;
  int? bathroomsCount;
  bool? isBooked;
  String? pricingType;
  List<dynamic>? imageUrls;
  String? phoneNumber1;

  PropertyListingRequestModel({
    this.title,
    this.description,
    this.category = "Luxury",
    this.status = "Pending",
    this.price,
    this.city,
    this.address,
    this.areaInMeters,
    this.listingType,
    this.offerPercentage = 0,
    this.hasOffer = false,
    this.bedroomsCount = 1,
    this.bathroomsCount = 1,
    this.isBooked = false,
    this.pricingType = "Fixed",
    this.imageUrls,
    this.phoneNumber1,
  });

  Map<String, dynamic> toJson() {
    // Map display values to backend enum literals "ForSale" / "ForRent" (no spaces)
    final normalized = (listingType ?? "ForSale").replaceAll(' ', '').toLowerCase();
    String formattedListingType = "ForSale";
    if (normalized == "forrent") {
      formattedListingType = "ForRent";
    } else if (normalized == "forsale") {
      formattedListingType = "ForSale";
    }

    return {
      "title": title ?? "",
      "description": description ?? "",
      "category": category ?? "Luxury",
      "status": status ?? "Pending",
      "price": price ?? 0,
      "city": city ?? "",
      "address": address ?? "",
      "areaInMeters": areaInMeters ?? 0,
      "listingType": formattedListingType,
      "offerPercentage": offerPercentage ?? 0,
      "hasOffer": hasOffer ?? false,
      "bedroomsCount": bedroomsCount ?? 1,
      "bathroomsCount": bathroomsCount ?? 1,
      "isBooked": isBooked ?? false,
      "pricingType": pricingType ?? "Fixed",
      "imageUrls": imageUrls ?? [],
      "phoneNumber1": phoneNumber1 ?? "01012345678",
    };
  }
}
