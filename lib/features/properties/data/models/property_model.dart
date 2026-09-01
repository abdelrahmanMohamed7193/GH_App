class PropertyModel {
  final int id;
  final String title;
  final String price;
  final String city;
  final double areaInMeters;
  final int bedroomsCount;
  final int bathroomsCount;
  final String imageUrl;
  final String transactionType;
  final bool isFavorite;

  const PropertyModel({
    required this.id,
    required this.title,
    required this.price,
    required this.city,
    required this.areaInMeters,
    required this.bedroomsCount,
    required this.bathroomsCount,
    required this.imageUrl,
    required this.transactionType,
    this.isFavorite = false,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      price: json['price'] as String? ?? '',
      city: json['city'] as String? ?? '',
      areaInMeters: (json['areaInMeters'] as num?)?.toDouble() ?? 0.0,
      bedroomsCount: json['bedroomsCount'] as int? ?? 0,
      bathroomsCount: json['bathroomsCount'] as int? ?? 0,
      imageUrl: json['imageUrl'] as String? ?? '',
      transactionType: json['transactionType'] as String? ?? 'forBuy',
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'city': city,
      'areaInMeters': areaInMeters,
      'bedroomsCount': bedroomsCount,
      'bathroomsCount': bathroomsCount,
      'imageUrl': imageUrl,
      'transactionType': transactionType,
      'isFavorite': isFavorite,
    };
  }

  PropertyModel copyWith({
    int? id,
    String? title,
    String? price,
    String? city,
    double? areaInMeters,
    int? bedroomsCount,
    int? bathroomsCount,
    String? imageUrl,
    String? transactionType,
    bool? isFavorite,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      city: city ?? this.city,
      areaInMeters: areaInMeters ?? this.areaInMeters,
      bedroomsCount: bedroomsCount ?? this.bedroomsCount,
      bathroomsCount: bathroomsCount ?? this.bathroomsCount,
      imageUrl: imageUrl ?? this.imageUrl,
      transactionType: transactionType ?? this.transactionType,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  static const List<PropertyModel> mockList = [
    PropertyModel(
      id: 1,
      title: 'Modern Villa',
      price: '\$1,200,000',
      city: 'New Cairo',
      areaInMeters: 240,
      bedroomsCount: 4,
      bathroomsCount: 3,
      imageUrl:
          'https://images.unsplash.com/photo-1613977257363-707ba9348227?auto=format&fit=crop&w=800&q=80',
      transactionType: 'forBuy',
      isFavorite: false,
    ),
    // PropertyModel(
    //   id: 2,
    //   title: 'Elegant Apartment',
    //   price: '\$850,000',
    //   city: 'Sheikh Zayed',
    //   areaInMeters: 195,
    //   bedroomsCount: 3,
    //   bathroomsCount: 2,
    //   imageUrl:
    //       'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
    //   transactionType: 'forBuy',
    //   isFavorite: true,
    // ),
    // PropertyModel(
    //   id: 3,
    //   title: 'Sea View Chalet',
    //   price: '\$2,100,000',
    //   city: 'North Coast',
    //   areaInMeters: 320,
    //   bedroomsCount: 5,
    //   bathroomsCount: 4,
    //   imageUrl:
    //       'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=800&q=80',
    //   transactionType: 'forBuy',
    //   isFavorite: false,
    // ),
    // PropertyModel(
    //   id: 4,
    //   title: 'Downtown Studio',
    //   price: '\$950',
    //   city: 'New Capital',
    //   areaInMeters: 175,
    //   bedroomsCount: 3,
    //   bathroomsCount: 2,
    //   imageUrl:
    //       'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?auto=format&fit=crop&w=800&q=80',
    //   transactionType: 'forRent',
    //   isFavorite: false,
    // ),
    // PropertyModel(
    //   id: 5,
    //   title: 'Garden House',
    //   price: '\$1,500,000',
    //   city: 'Maadi',
    //   areaInMeters: 220,
    //   bedroomsCount: 4,
    //   bathroomsCount: 3,
    //   imageUrl:
    //       'https://images.unsplash.com/photo-1600585154526-990dced4db0d?auto=format&fit=crop&w=800&q=80',
    //   transactionType: 'forBuy',
    //   isFavorite: true,
    // ),
    // PropertyModel(
    //   id: 6,
    //   title: 'Cozy Flat',
    //   price: '\$720,000',
    //   city: '6th October',
    //   areaInMeters: 140,
    //   bedroomsCount: 2,
    //   bathroomsCount: 2,
    //   imageUrl:
    //       'https://images.unsplash.com/photo-1600573472550-8090b5e0745e?auto=format&fit=crop&w=800&q=80',
    //   transactionType: 'forBuy',
    //   isFavorite: false,
    // ),
  ];
}
