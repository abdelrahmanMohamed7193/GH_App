import 'package:aqarat/features/properties/data/models/properties_model.dart';

class PropertyModel {
  final int id;
  final String price;
  final String location;
  final int beds;
  final int baths;
  final double area;
  final String status;
  final String imagePath;
  final bool isFavorite;
  final bool hasOffer;
  final double offerPercentage;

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
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as int? ?? 0,
      price: json['price'] as String? ?? '',
      location: json['location'] as String? ?? '',
      beds: json['beds'] as int? ?? 0,
      baths: json['baths'] as int? ?? 0,
      area: (json['area'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? '',
      imagePath: json['imagePath'] as String? ?? '',
      isFavorite: json['isFavorite'] as bool? ?? false,
      hasOffer: json['hasOffer'] as bool? ?? false,
      offerPercentage: (json['offerPercentage'] as num?)?.toDouble() ?? 0.0,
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
      beds: 0,
      baths: 0,
      area: toDouble(item.areaInMeters),
      status: item.status ?? '',
      imagePath: firstImage,
      isFavorite: false,
      hasOffer: offer != 0.0,
      offerPercentage: offer,
    );
  }
}
