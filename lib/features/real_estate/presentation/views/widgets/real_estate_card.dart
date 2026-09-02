import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class RealEstateCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final bool isGrid;

  const RealEstateCard({
    super.key,
    required this.property,
    required this.onTap,
    required this.onFavoriteTap,
    this.isGrid = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
              _buildImage(),
              _buildGradientOverlay(),
              _buildTopBar(),
              _buildPriceAndLocation(),
              _buildSpecsBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (property.imagePath.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: property.imagePath,
        fit: BoxFit.cover,
        placeholder: (_, _) => Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(color: Colors.white),
        ),
        errorWidget: (_, _, _) => _buildPlaceholder(),
      );
    }
    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppColors.primarySoft,
      child: Center(
        child: Icon(
          Icons.home_work_outlined,
          color: AppColors.primary,
          size: 40.sp,
        ),
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.15),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.4),
          ],
          stops: const [0.0, 0.4, 1.0],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return PositionedDirectional(
      top: 12.h,
      start: 12.w,
      end: 12.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [_buildStatusBadge(), _buildFavoriteButton()],
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: isGrid ? 8.w : 12.w,
        vertical: isGrid ? 4.h : 6.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star_rounded,
            size: 17.sp,
            color: Colors.amber.shade700,
          ),
          SizedBox(width: 4.w),
          Text(
            _getLocalizedStatus(property.status),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isGrid ? 9.sp : 11.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return GestureDetector(
      onTap: onFavoriteTap,
      child: Container(
        padding: EdgeInsets.all(7.w),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(
          property.isFavorite
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          size: 18.sp,
          color: property.isFavorite
              ? Colors.red.shade800
              : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildPriceAndLocation() {
    return PositionedDirectional(
      start: 12.w,
      bottom: 58.h,
      end: 12.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 5.h,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Text(
              property.price,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: isGrid ? 10.sp : 13.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 10.w,
              vertical: 5.h,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 13.sp,
                  color: AppColors.textPrimary,
                ),
                SizedBox(width: 4.w),
                Flexible(
                  child: Text(
                    property.location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isGrid ? 9.sp : 11.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecsBar() {
    return PositionedDirectional(
      start: 13.w,
      end: 13.w,
      bottom: 10.h,
      child: Container(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: isGrid ? 4.w : 12.w,
          vertical: 7.h,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSpecItem(
                icon: Icons.bed_outlined,
                text: '${property.beds} ${LangKeys.bed.tr()}',
                color: AppColors.specBed,
              ),
              _buildDivider(),
              _buildSpecItem(
                icon: Icons.bathtub_outlined,
                text: '${property.baths} ${LangKeys.bath.tr()}',
                color: AppColors.specBath,
              ),
              _buildDivider(),
              _buildSpecItem(
                icon: Icons.square_foot_rounded,
                text: '${property.area.toInt()} ${LangKeys.sqm.tr()}',
                color: AppColors.specArea,
              ),
            ],
          ),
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
      children: [
        Icon(icon, size: isGrid ? 12.sp : 16.sp, color: color),
        SizedBox(width: 4.w),
        Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: isGrid ? 9.sp : 11.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(height: 12.h, width: 1, color: AppColors.grey300);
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
