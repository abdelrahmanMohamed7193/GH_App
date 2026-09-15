import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/field_visibility.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class PropertyGridCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const PropertyGridCard({
    super.key,
    required this.property,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImage(),
            _buildInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Expanded(
      flex: 5,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
            child: SizedBox(
              width: double.infinity,
              child: property.imagePath.startsWith('http')
                  ? CachedNetworkImage(
                      imageUrl: property.imagePath,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(color: Colors.white),
                      ),
                      errorWidget: (_, _, _) => _buildPlaceholder(),
                    )
                  : _buildPlaceholder(),
            ),
          ),
          Positioned(
            top: 10.h,
            left: 10.w,
            child: _buildStatusBadge(),
          ),
          Positioned(
            top: 10.h,
            right: 10.w,
            child: _buildFavoriteButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppColors.primarySoft,
      child: Center(
        child: Icon(
          Icons.home_work_outlined,
          color: AppColors.primary,
          size: 36.sp,
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    if (!hasText(property.status)) return const SizedBox.shrink();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Text(
        property.status,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return GestureDetector(
      onTap: onFavoriteTap,
      child: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(
          property.isFavorite
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          size: 16.sp,
          color: property.isFavorite ? Colors.red : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildInfo() {
    final showPrice = hasPriceText(property.price);
    final showLocation = hasText(property.location);
    final specs = <Widget>[];
    if (hasCount(property.beds)) {
      specs.add(
        _buildSpecItem(
          icon: Icons.bed_outlined,
          text: '${property.beds} Bed',
          color: AppColors.specBed,
        ),
      );
    }
    if (hasCount(property.baths)) {
      specs.add(
        _buildSpecItem(
          icon: Icons.bathtub_outlined,
          text: '${property.baths} Bath',
          color: AppColors.specBath,
        ),
      );
    }
    if (property.area > 0) {
      specs.add(
        _buildSpecItem(
          icon: Icons.square_foot_rounded,
          text: '${property.area.toInt()} sqm',
          color: AppColors.specArea,
        ),
      );
    }
    return Expanded(
      flex: 4,
      child: Padding(
        padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (showPrice)
              Text(
                property.price,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontFamily: 'Cairo',
                ),
              ),
            if (showLocation)
              Row(
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    size: 13.sp,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      property.location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.textSecondary,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),
            if (specs.isNotEmpty)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < specs.length; i++) ...[
                    if (i > 0) SizedBox(width: 6.w),
                    specs[i],
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecItem({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 10.sp, color: color),
        SizedBox(width: 1.w),
        Text(
          text,
          style: TextStyle(
            fontSize: 8.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}
