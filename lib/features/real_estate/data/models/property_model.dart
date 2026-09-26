import 'package:aqarat/features/properties/data/models/properties_model.dart';

class PropertyModel {
  final int id;
  final String title;
  final dynamic price;
  final String location;
  final String city;
  final String address;
  final dynamic beds;
  final dynamic baths;
  final dynamic area;
  final String status;
  final String imagePath;
  final List<String> imageUrls;
  final bool isFavorite;
  final bool hasOffer;
  final dynamic offerPercentage;
  final bool isBooked;
  final dynamic nightsMinStay;
  final dynamic academicTermDuration;
  final dynamic seatsCapacity;
  final String category;
  final String listingType;
  final String phoneNumber1;
  final String phoneNumber2;
  final String googleMapsLink;
  final String pricingType;
  final dynamic hotelRoomType;
  final dynamic workspaceCategory;
  final dynamic capacity;
  final dynamic genderType;
  final dynamic roomType;
  final dynamic nearestUniversity;
  final dynamic amenities;

  const PropertyModel({
    required this.id,
    this.title = '',
    required this.price,
    required this.location,
    this.city = '',
    this.address = '',
    required this.beds,
    required this.baths,
    required this.area,
    required this.status,
    required this.imagePath,
    this.imageUrls = const [],
    this.isFavorite = false,
    this.hasOffer = false,
    this.offerPercentage = 0.0,
    this.isBooked = false,
    this.nightsMinStay,
    this.academicTermDuration,
    this.seatsCapacity,
    this.category = '',
    this.listingType = '',
    this.phoneNumber1 = '',
    this.phoneNumber2 = '',
    this.googleMapsLink = '',
    this.pricingType = '',
    this.hotelRoomType,
    this.workspaceCategory,
    this.capacity,
    this.genderType,
    this.roomType,
    this.nearestUniversity,
    this.amenities,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      price: json['price']?.toString() ?? '',
      location: json['location'] as String? ?? '',
      city: json['city'] as String? ?? '',
      address: json['address'] as String? ?? '',
      beds: json['beds'] as int? ?? 0,
      baths: json['baths'] as int? ?? 0,
      area: (json['area'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? '',
      imagePath: json['imagePath'] as String? ?? '',
      imageUrls: json['imageUrls'] != null
          ? List<String>.from(json['imageUrls'])
          : const [],
      isFavorite: json['isFavorite'] as bool? ?? false,
      hasOffer: json['hasOffer'] as bool? ?? false,
      offerPercentage: (json['offerPercentage'] as num?)?.toDouble() ?? 0.0,
      isBooked: json['isBooked'] as bool? ?? false,
      nightsMinStay: json['nightsMinStay'],
      academicTermDuration: json['academicTermDuration'],
      seatsCapacity: json['seatsCapacity'],
      category: json['category'] as String? ?? '',
      listingType: json['listingType'] as String? ?? '',
      phoneNumber1: json['phoneNumber1'] as String? ?? '',
      phoneNumber2: json['phoneNumber2'] as String? ?? '',
      googleMapsLink: json['googleMapsLink'] as String? ?? '',
      pricingType: json['pricingType'] as String? ?? '',
      hotelRoomType: json['hotelRoomType'],
      workspaceCategory: json['workspaceCategory'],
      capacity: json['capacity'],
      genderType: json['genderType'],
      roomType: json['roomType'],
      nearestUniversity: json['nearestUniversity'],
      amenities: json['amenities'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'location': location,
      'city': city,
      'address': address,
      'beds': beds,
      'baths': baths,
      'area': area,
      'status': status,
      'imagePath': imagePath,
      'imageUrls': imageUrls,
      'isFavorite': isFavorite,
      'hasOffer': hasOffer,
      'offerPercentage': offerPercentage,
      'isBooked': isBooked,
      'nightsMinStay': nightsMinStay,
      'academicTermDuration': academicTermDuration,
      'seatsCapacity': seatsCapacity,
      'category': category,
      'listingType': listingType,
      'phoneNumber1': phoneNumber1,
      'phoneNumber2': phoneNumber2,
      'googleMapsLink': googleMapsLink,
      'pricingType': pricingType,
      'hotelRoomType': hotelRoomType,
      'workspaceCategory': workspaceCategory,
      'capacity': capacity,
      'genderType': genderType,
      'roomType': roomType,
      'nearestUniversity': nearestUniversity,
      'amenities': amenities,
    };
  }

  PropertyModel copyWith({
    int? id,
    String? title,
    String? price,
    String? location,
    String? city,
    String? address,
    int? beds,
    int? baths,
    double? area,
    String? status,
    String? imagePath,
    List<String>? imageUrls,
    bool? isFavorite,
    bool? hasOffer,
    double? offerPercentage,
    bool? isBooked,
    int? nightsMinStay,
    dynamic academicTermDuration,
    int? seatsCapacity,
    String? category,
    String? listingType,
    String? phoneNumber1,
    String? phoneNumber2,
    String? googleMapsLink,
    String? pricingType,
    dynamic hotelRoomType,
    dynamic workspaceCategory,
    dynamic capacity,
    dynamic genderType,
    dynamic roomType,
    dynamic nearestUniversity,
    dynamic amenities,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      location: location ?? this.location,
      city: city ?? this.city,
      address: address ?? this.address,
      beds: beds ?? this.beds,
      baths: baths ?? this.baths,
      area: area ?? this.area,
      status: status ?? this.status,
      imagePath: imagePath ?? this.imagePath,
      imageUrls: imageUrls ?? this.imageUrls,
      isFavorite: isFavorite ?? this.isFavorite,
      hasOffer: hasOffer ?? this.hasOffer,
      offerPercentage: offerPercentage ?? this.offerPercentage,
      isBooked: isBooked ?? this.isBooked,
      nightsMinStay: nightsMinStay ?? this.nightsMinStay,
      academicTermDuration: academicTermDuration ?? this.academicTermDuration,
      seatsCapacity: seatsCapacity ?? this.seatsCapacity,
      category: category ?? this.category,
      listingType: listingType ?? this.listingType,
      phoneNumber1: phoneNumber1 ?? this.phoneNumber1,
      phoneNumber2: phoneNumber2 ?? this.phoneNumber2,
      googleMapsLink: googleMapsLink ?? this.googleMapsLink,
      pricingType: pricingType ?? this.pricingType,
      hotelRoomType: hotelRoomType ?? this.hotelRoomType,
      workspaceCategory: workspaceCategory ?? this.workspaceCategory,
      capacity: capacity ?? this.capacity,
      genderType: genderType ?? this.genderType,
      roomType: roomType ?? this.roomType,
      nearestUniversity: nearestUniversity ?? this.nearestUniversity,
      amenities: amenities ?? this.amenities,
    );
  }

  factory PropertyModel.fromItems(Items item) {
    double toDouble(dynamic value) {
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    final double offer = toDouble(item.offerPercentage);
    final String firstImage = (item.imageUrls?.isNotEmpty ?? false)
        ? item.imageUrls!.first.toString()
        : '';

    String buildLocation(String? c, String? a) {
      final cityStr = c ?? '';
      final addrStr = a ?? '';
      if (cityStr.isNotEmpty && addrStr.isNotEmpty) return '$cityStr, $addrStr';
      if (cityStr.isNotEmpty) return cityStr;
      return addrStr;
    }

    return PropertyModel(
      id: item.id ?? 0,
      title: item.title ?? '',
      price: item.price?.toString() ?? '',
      location: buildLocation(item.city, item.address),
      city: item.city ?? '',
      address: item.address ?? '',
      beds: item.bedroomsCount ?? 0,
      baths: item.bathroomsCount ?? 0,
      area: toDouble(item.areaInMeters),
      status: item.status ?? '',
      imagePath: firstImage,
      imageUrls: item.imageUrls ?? [],
      isFavorite: false,
      hasOffer: (item.hasOffer ?? false) && (offer > 0.0),
      offerPercentage: offer,
      isBooked: item.isBooked ?? false,
      nightsMinStay: item.nightsMinStay,
      academicTermDuration: item.academicTermDuration,
      seatsCapacity: item.seatsCapacity,
      category: item.category ?? '',
      listingType: item.listingType ?? '',
      phoneNumber1: item.phoneNumber1 ?? '',
      phoneNumber2: item.phoneNumber2 ?? '',
      googleMapsLink: item.googleMapsLink ?? '',
      pricingType: item.pricingType ?? '',
      hotelRoomType: item.hotelRoomType,
      workspaceCategory: item.workspaceCategory,
      capacity: item.capacity,
      genderType: item.genderType,
      roomType: item.roomType,
      nearestUniversity: item.nearestUniversity,
      amenities: item.amenities,
    );
  }
}
