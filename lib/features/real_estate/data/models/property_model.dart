import 'package:aqarat/features/properties/data/models/properties_model.dart';

class PropertyModel {
  final int id;
  final dynamic price;
  final String location;
  final dynamic beds;
  final dynamic baths;
  final dynamic area;
  final String status;
  final String imagePath;
  final bool isFavorite;
  final bool hasOffer;
  final dynamic offerPercentage;
  final bool isBooked;
  final dynamic nightsMinStay;
  final dynamic academicTermDuration;
  final dynamic seatsCapacity;
  final String category;
  final String listingType;

  const PropertyModel({
    required this.id,
    required this.price,
    required this.location,
    required this.beds,
    required this.baths,
    required this.area,
    required this.status,
    required this.imagePath,
    this.isFavorite = false,
    this.hasOffer = false,
    this.offerPercentage = 0.0,
    this.isBooked = false,
    this.nightsMinStay,
    this.academicTermDuration,
    this.seatsCapacity,
    this.category = '',
    this.listingType = '',
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as int? ?? 0,
      price: json['price']?.toString() ?? '',
      location: json['location'] as String? ?? '',
      beds: json['beds'] as int? ?? 0,
      baths: json['baths'] as int? ?? 0,
      area: (json['area'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? '',
      imagePath: json['imagePath'] as String? ?? '',
      isFavorite: json['isFavorite'] as bool? ?? false,
      hasOffer: json['hasOffer'] as bool? ?? false,
      offerPercentage: (json['offerPercentage'] as num?)?.toDouble() ?? 0.0,
      isBooked: json['isBooked'] as bool? ?? false,
      nightsMinStay: json['nightsMinStay'] as int?,
      academicTermDuration: json['academicTermDuration'] as int?,
      seatsCapacity: json['seatsCapacity'] as int?,
      category: json['category'] as String? ?? '',
      listingType: json['listingType'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'price': price,
      'location': location,
      'beds': beds,
      'baths': baths,
      'area': area,
      'status': status,
      'imagePath': imagePath,
      'isFavorite': isFavorite,
      'hasOffer': hasOffer,
      'offerPercentage': offerPercentage,
      'isBooked': isBooked,
      'nightsMinStay': nightsMinStay,
      'academicTermDuration': academicTermDuration,
      'seatsCapacity': seatsCapacity,
      'category': category,
      'listingType': listingType,
    };
  }

  PropertyModel copyWith({
    int? id,
    String? price,
    String? location,
    int? beds,
    int? baths,
    double? area,
    String? status,
    String? imagePath,
    bool? isFavorite,
    bool? hasOffer,
    double? offerPercentage,
    bool? isBooked,
    int? nightsMinStay,
    int? academicTermDuration,
    int? seatsCapacity,
    String? category,
    String? listingType,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      price: price ?? this.price,
      location: location ?? this.location,
      beds: beds ?? this.beds,
      baths: baths ?? this.baths,
      area: area ?? this.area,
      status: status ?? this.status,
      imagePath: imagePath ?? this.imagePath,
      isFavorite: isFavorite ?? this.isFavorite,
      hasOffer: hasOffer ?? this.hasOffer,
      offerPercentage: offerPercentage ?? this.offerPercentage,
      isBooked: isBooked ?? this.isBooked,
      nightsMinStay: nightsMinStay ?? this.nightsMinStay,
      academicTermDuration: academicTermDuration ?? this.academicTermDuration,
      seatsCapacity: seatsCapacity ?? this.seatsCapacity,
      category: category ?? this.category,
      listingType: listingType ?? this.listingType,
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

    return PropertyModel(
      id: item.id ?? 0,
      price: item.price?.toString() ?? '',
      location: item.city ?? item.address ?? '',
      beds: item.bedroomsCount ?? 0,
      baths: item.bathroomsCount ?? 0,
      area: toDouble(item.areaInMeters),
      status: item.status ?? '',
      imagePath: firstImage,
      isFavorite: false,
      hasOffer: (item.hasOffer ?? false) && (offer > 0.0),
      offerPercentage: offer,
      isBooked: item.isBooked ?? false,
      nightsMinStay: item.nightsMinStay,
      academicTermDuration: item.academicTermDuration,
      seatsCapacity: item.seatsCapacity,
      category: item.category ?? '',
      listingType: item.listingType ?? '',
    );
  }
}
