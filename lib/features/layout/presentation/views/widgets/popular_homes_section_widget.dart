import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/layout/data/models/property_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class PopularHomesSectionWidget extends StatelessWidget {
  final List<PropertyModel>? properties;
  final ValueChanged<PropertyModel>? onPropertyTap;
  final ValueChanged<PropertyModel>? onFavoriteTap;
  final VoidCallback? onSeeAllTap;

  const PopularHomesSectionWidget({
    super.key,
    this.properties,
    this.onPropertyTap,
    this.onFavoriteTap,
    this.onSeeAllTap,
  });

  static final List<PropertyModel> defaultProperties = [
    const PropertyModel(
      id: 1,
      price: '\$1,200,000',
      location: 'New Cairo',
      beds: 4,
      baths: 6,
      area: 240,
      status: 'forBuy',
      imagePath:
          'https://images.unsplash.com/photo-1613977257363-707ba9348227?auto=format&fit=crop&w=800&q=80',
      isFavorite: false,
    ),
    const PropertyModel(
      id: 2,
      price: '\$850,000',
      location: 'Sheikh Zayed',
      beds: 3,
      baths: 3,
      area: 195,
      status: 'forBuy',
      imagePath:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
      isFavorite: true,
    ),
    const PropertyModel(
      id: 3,
      price: '\$2,100,000',
      location: 'North Coast',
      beds: 5,
      baths: 5,
      area: 320,
      status: 'forRent',
      imagePath:
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=800&q=80',
      isFavorite: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final list = (properties != null && properties!.isNotEmpty)
        ? properties!
        : defaultProperties;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header (Title & See all)
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                LangKeys.popularHomes.tr(),
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
              ),
              InkWell(
                onTap: onSeeAllTap ?? () {},
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 4.w,
                    vertical: 2.h,
                  ),
                  child: Text(
                    LangKeys.seeAll.tr(),
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 14.h),

        // Horizontal List of Property Cards
        SizedBox(
          height: 275.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            itemCount: list.length,
            separatorBuilder: (_, _) => SizedBox(width: 14.w),
            itemBuilder: (context, index) {
              final property = list[index];
              return _buildPropertyCard(context, property);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPropertyCard(BuildContext context, PropertyModel property) {
    return GestureDetector(
      onTap: () => onPropertyTap?.call(property),
      child: Container(
        width: 275.w,
        height: 275.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background Image
              if (property.imagePath.startsWith('http'))
                CachedNetworkImage(
                  imageUrl: property.imagePath,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(color: Colors.white),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.primarySoft,
                    child: Center(
                      child: Icon(
                        Icons.home_work_outlined,
                        color: AppColors.primary,
                        size: 40.sp,
                      ),
                    ),
                  ),
                )
              else
                Container(
                  color: AppColors.primarySoft,
                  child: Center(
                    child: Icon(
                      Icons.home_work_outlined,
                      color: AppColors.primary,
                      size: 40.sp,
                    ),
                  ),
                ),

              // Soft Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.15),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.35),
                    ],
                    stops: const [0.0, 0.4, 1.0],
                  ),
                ),
              ),

              // Top Row: Status Badge & Favorite Button
              PositionedDirectional(
                top: 12.h,
                start: 12.w,
                end: 12.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Floating Status Badge ("* For Buy" / "* للبيع")
                    Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 13.sp,
                            color: const Color(0xFF1E293B),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            _getLocalizedStatus(property.status),
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1E293B),
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Heart Favorite Button
                    GestureDetector(
                      onTap: () => onFavoriteTap?.call(property),
                      child: Container(
                        padding: EdgeInsets.all(7.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Icon(
                          property.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 18.sp,
                          color: property.isFavorite
                              ? Colors.red
                              : const Color(0xFF1E293B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Middle-Left/Start Overlay Tags (Price & Location)
              PositionedDirectional(
                start: 12.w,
                bottom: 60.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Price Tag
                    Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Text(
                        property.price,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                    SizedBox(height: 6.h),

                    // Location Tag
                    Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            size: 13.sp,
                            color: const Color(0xFF1E293B),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            property.location,
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom Specs Bar (Beds, Bath, Sqm)
              PositionedDirectional(
                start: 12.w,
                end: 12.w,
                bottom: 10.h,
                child: Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Beds
                      Row(
                        children: [
                          Icon(
                            Icons.bed_outlined,
                            size: 16.sp,
                            color: const Color(0xFF8C7355),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            '${property.beds} ${LangKeys.bed.tr()}',
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1E293B),
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),

                      Container(
                        height: 12.h,
                        width: 1,
                        color: Colors.grey.shade300,
                      ),

                      // Baths
                      Row(
                        children: [
                          Icon(
                            Icons.bathtub_outlined,
                            size: 15.sp,
                            color: const Color(0xFF64748B),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            '${property.baths} ${LangKeys.bath.tr()}',
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1E293B),
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),

                      Container(
                        height: 12.h,
                        width: 1,
                        color: Colors.grey.shade300,
                      ),

                      // Sqm Area
                      Row(
                        children: [
                          Icon(
                            Icons.square_foot_rounded,
                            size: 16.sp,
                            color: const Color(0xFF5A738E),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            '${property.area.toInt()} ${LangKeys.sqm.tr()}',
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1E293B),
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getLocalizedStatus(String status) {
    if (status == 'forRent' ||
        status.toLowerCase().contains('rent') ||
        status.contains('إيجار')) {
      return LangKeys.forRent.tr();
    }
    return LangKeys.forBuy.tr();
  }
}
