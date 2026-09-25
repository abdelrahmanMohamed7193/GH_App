import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/properties/data/models/properties_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class PropertyCard extends StatelessWidget {
  final Items property;

  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isFavorite;

  const PropertyCard({
    super.key,
    required this.property,
    this.onTap,
    this.onFavoriteTap,
    this.isFavorite = false,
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

  // =========================================================
  // Image
  // =========================================================

  Widget _buildImage() {
    final String imageUrl = _getFirstImage();

    return Expanded(
      flex: 5,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(18.r),
            ),
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: imageUrl.isNotEmpty &&
                  imageUrl.startsWith('http')
                  ? CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (_, __) {
                  return _buildShimmer();
                },
                errorWidget: (_, __, ___) {
                  return _buildPlaceholder();
                },
              )
                  : _buildPlaceholder(),
            ),
          ),

          // ===================================================
          // Status Badge
          // ===================================================

          PositionedDirectional(
            top: 10.h,
            start: 10.w,
            child: _buildStatusBadge(),
          ),

          // ===================================================
          // Favorite
          // ===================================================

          PositionedDirectional(
            top: 10.h,
            end: 10.w,
            child: _buildFavoriteButton(),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // Get First Image
  // =========================================================

  String _getFirstImage() {
    if (property.imageUrls == null ||
        property.imageUrls!.isEmpty) {
      return '';
    }

    final image = property.imageUrls!.first;

    if (image == null) {
      return '';
    }

    return image.toString();
  }

  // =========================================================
  // Shimmer
  // =========================================================

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        color: Colors.white,
      ),
    );
  }

  // =========================================================
  // Placeholder
  // =========================================================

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

  // =========================================================
  // Status Badge
  // =========================================================

  Widget _buildStatusBadge() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 4.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Text(
        _getStatusLabel(),
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  // =========================================================
  // Status Label
  // =========================================================

  String _getStatusLabel() {
    final status = property.status?.toLowerCase() ?? '';

    if (status.contains('rent') ||
        status.contains('إيجار')) {
      return LangKeys.forRent.tr();
    }

    if (status.contains('sale') ||
        status.contains('sell') ||
        status.contains('بيع')) {
      return LangKeys.forBuy.tr();
    }

    if (property.status != null &&
        property.status!.isNotEmpty) {
      return property.status!;
    }

    return LangKeys.realEstate.tr();
  }

  // =========================================================
  // Favorite Button
  // =========================================================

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
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 16.sp,
          color: isFavorite ? AppColors.error : AppColors.textPrimary,
        ),
      ),
    );
  }

  // =========================================================
  // Info
  // =========================================================

  Widget _buildInfo() {
    return Expanded(
      flex: 4,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          12.w,
          10.h,
          12.w,
          10.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // =================================================
            // Title
            // =================================================

            Text(
              property.title ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),

            // =================================================
            // Price (soft-hidden for Real Estate)
            // =================================================

            // Text(
            //   _formatPrice(),
            //   maxLines: 1,
            //   overflow: TextOverflow.ellipsis,
            //   style: TextStyle(
            //     fontSize: 15.sp,
            //     fontWeight: FontWeight.bold,
            //     color: AppColors.primary,
            //     fontFamily: 'Cairo',
            //   ),
            // ),

            // =================================================
            // Location
            // =================================================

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
                    _getLocation(),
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

            // =================================================
            // Area + Category
            // =================================================

            Row(
              children: [
                if (property.areaInMeters != null)
                  _buildSpecItem(
                    icon: Icons.square_foot_rounded,
                    text:
                    '${property.areaInMeters} ${LangKeys.sqm.tr()}',
                    color: AppColors.specArea,
                  ),

                if (property.areaInMeters != null &&
                    property.category != null &&
                    property.category!.isNotEmpty)
                  SizedBox(width: 8.w),

                if (property.category != null &&
                    property.category!.isNotEmpty)
                  _buildSpecItem(
                    icon: Icons.home_work_outlined,
                    text: property.category!,
                    color: AppColors.primary,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // Price Formatter
  // =========================================================

  String _formatPrice() {
    if (property.price == null) {
      return '--';
    }

    final price = property.price!;

    // 1,000,000
    final formatted =
    price.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (match) => '${match[1]},',
    );

    return '$formatted EGP';
  }

  // =========================================================
  // Location
  // =========================================================

  String _getLocation() {
    final city = property.city ?? '';
    final address = property.address ?? '';

    if (city.isNotEmpty && address.isNotEmpty) {
      return '$city, $address';
    }

    if (city.isNotEmpty) {
      return city;
    }

    if (address.isNotEmpty) {
      return address;
    }

    return '--';
  }

  // =========================================================
  // Specification Item
  // =========================================================

  Widget _buildSpecItem({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 11.sp,
            color: color,
          ),
          SizedBox(width: 2.w),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 8.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}