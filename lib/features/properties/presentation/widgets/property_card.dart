import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/properties/data/models/property_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class PropertyCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const PropertyCard({
    super.key,
    required this.property,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18.r),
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
              height: double.infinity,
              child: property.imageUrl.startsWith('http')
                  ? CachedNetworkImage(
                      imageUrl: property.imageUrl,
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
          PositionedDirectional(
            top: 10.h,
            start: 10.w,
            child: _buildTagBadge(),
          ),
          PositionedDirectional(
            top: 10.h,
            end: 10.w,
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

  Widget _buildTagBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Text(
        _getTransactionLabel(),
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
          color: property.isFavorite ? AppColors.error : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildInfo() {
    return Expanded(
      flex: 4,
      child: Padding(
        padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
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
                    property.city,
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
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSpecItem(
                  icon: Icons.bed_outlined,
                  text: '${property.bedroomsCount} ${LangKeys.bed.tr()}',
                  color: AppColors.specBed,
                ),
                SizedBox(width: 6.w),
                _buildSpecItem(
                  icon: Icons.bathtub_outlined,
                  text: '${property.bathroomsCount} ${LangKeys.bath.tr()}',
                  color: AppColors.specBath,
                ),
                SizedBox(width: 6.w),
                _buildSpecItem(
                  icon: Icons.square_foot_rounded,
                  text: '${property.areaInMeters.toInt()} ${LangKeys.sqm.tr()}',
                  color: AppColors.specArea,
                ),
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
        SizedBox(width: 2.w),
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

  String _getTransactionLabel() {
    if (property.transactionType.toLowerCase().contains('rent') ||
        property.transactionType.contains('إيجار')) {
      return LangKeys.forRent.tr();
    }
    return LangKeys.forBuy.tr();
  }
}
