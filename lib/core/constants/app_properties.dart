import 'package:aqarat/features/real_estate/data/models/property_model.dart';

class AppProperties {
  AppProperties._();

  static const List<PropertyModel> defaultProperties = [
    PropertyModel(
      id: 1,
      price: '\$1,200,000',
      location: 'New Cairo',
      beds: 4,
      baths: 6,
      area: 240,
      status: 'For Buy',
      imagePath:
          'https://images.unsplash.com/photo-1613977257363-707ba9348227?auto=format&fit=crop&w=800&q=80',
      isFavorite: false,
      hasOffer: true,
      offerPercentage: 10,
    ),
    PropertyModel(
      id: 2,
      price: '\$850,000',
      location: 'Sheikh Zayed',
      beds: 3,
      baths: 3,
      area: 195,
      status: 'For Buy',
      imagePath:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
      isFavorite: true,
      hasOffer: true,
      offerPercentage: 15,
    ),
    PropertyModel(
      id: 3,
      price: '\$2,100,000',
      location: 'North Coast',
      beds: 5,
      baths: 5,
      area: 320,
      status: 'For Buy',
      imagePath:
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=800&q=80',
      isFavorite: false,
      hasOffer: true,
      offerPercentage: 20,
    ),
    PropertyModel(
      id: 4,
      price: '\$950,000',
      location: 'New Capital',
      beds: 3,
      baths: 2,
      area: 175,
      status: 'For Rent',
      imagePath:
          'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?auto=format&fit=crop&w=800&q=80',
      isFavorite: false,
    ),
    PropertyModel(
      id: 5,
      price: '\$1,500,000',
      location: 'Maadi',
      beds: 4,
      baths: 3,
      area: 220,
      status: 'For Buy',
      imagePath:
          'https://images.unsplash.com/photo-1600585154526-990dced4db0d?auto=format&fit=crop&w=800&q=80',
      isFavorite: true,
    ),
    PropertyModel(
      id: 6,
      price: '\$720,000',
      location: '6th October',
      beds: 2,
      baths: 2,
      area: 140,
      status: 'For Buy',
      imagePath:
          'https://images.unsplash.com/photo-1600573472550-8090b5e0745e?auto=format&fit=crop&w=800&q=80',
      isFavorite: false,
    ),
  ];
}
