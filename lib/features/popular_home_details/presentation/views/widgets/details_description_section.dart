import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsDescriptionSection extends StatelessWidget {
  final PropertyModel property;

  const DetailsDescriptionSection({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Description',
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            'Beautiful property located in ${property.location}. '
            'This stunning home features ${property.beds} bedrooms, '
            '${property.baths} bathrooms, and spans ${property.area.toInt()} square meters. '
            'Perfect for those seeking a luxurious lifestyle in a prime location.',
            style: TextStyle(
              fontSize: 13.5.sp,
              height: 1.7,
              color: AppColors.textSecondary,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }
}
