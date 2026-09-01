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
    );
  }
}
