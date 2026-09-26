import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/helpers.dart'; // مسار ملف الـ Helpers عندك
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../data/models/properties_details_model.dart';

class DetailsLocationCard extends StatelessWidget {
  final PropertiesDetailsModel property;

  const DetailsLocationCard({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final bool hasMapLink =
        property.googleMapsLink != null &&
        property.googleMapsLink!.trim().isNotEmpty;
    final bool hasCoordinates =
        property.latitude != null && property.longitude != null;
    final bool canOpenMap = hasMapLink || hasCoordinates;

    double? parseCoord(dynamic val) {
      if (val is num) return val.toDouble();
      if (val is String) return double.tryParse(val);
      return null;
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Location',
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 10.h),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: canOpenMap
                  ? () => Helpers.openMapLink(
                      mapLink: property.googleMapsLink,
                      latitude: parseCoord(property.latitude),
                      longitude: parseCoord(property.longitude),
                    )
                  : null,
              borderRadius: BorderRadius.circular(20.r),
              child: Ink(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      size: 36.sp,
                      color: AppColors.primary,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      property.city ?? '',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    if (property.address != null &&
                        property.address!.isNotEmpty) ...[
                      SizedBox(height: 4.h),
                      Text(
                        property.address!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.textSecondary,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                    if (canOpenMap) ...[
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.map_outlined,
                            size: 14.sp,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Open in Google Maps',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
