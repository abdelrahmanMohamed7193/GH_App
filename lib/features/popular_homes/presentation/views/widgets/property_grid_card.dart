import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/field_visibility.dart';
import 'package:aqarat/features/home/presentation/views/widgets/home_offer_badge.dart';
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
              color: AppColors.shadow,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImage(),
            _buildInfo(context),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    final double offerVal = property.offerPercentage is num
        ? (property.offerPercentage as num).toDouble()
        : (double.tryParse(property.offerPercentage.toString()) ?? 0.0);
    final bool showOffer = property.hasOffer && offerVal > 0;

    return Expanded(
      flex: 5,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: property.imagePath.startsWith('http')
                  ? CachedNetworkImage(
                      imageUrl: property.imagePath,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => Shimmer.fromColors(
                        baseColor: AppColors.grey300,
                        highlightColor: AppColors.grey100,
                        child: Container(color: AppColors.surface),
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
          if (showOffer)
            PositionedDirectional(
              top: 0,
              start: 0,
              child: HomeOfferBadge(offerPercentage: offerVal),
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
        color: AppColors.surface.withValues(alpha: 0.92),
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
          color: AppColors.surface.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(
          property.isFavorite
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          size: 16.sp,
          color: property.isFavorite ? AppColors.accentRed : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildInfo(BuildContext context) {
    final catLower = property.category.toLowerCase();
    final bool isRealEstate = catLower.contains('luxury') || catLower.contains('real');

    // Hide price only for Real Estate/Luxury; show for all other categories
    final showPrice = hasPriceText(property.price) && !isRealEstate;
    final showLocation = hasText(property.location);
    final showCategory = hasText(property.category);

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
        padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (showCategory)
              _buildCategoryBadge(context, property.category),
            if (showPrice)
              Text(
                _formatPrice(property.price),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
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
                    size: 12.sp,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      property.location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5.sp,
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

  Widget _buildCategoryBadge(BuildContext context, String category) {
    final String label = _getCategoryLabel(context, category);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 9.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }

  String _getCategoryLabel(BuildContext context, String category) {
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final cat = category.toLowerCase();
    if (cat.contains('luxury')) {
      return isArabic ? 'فاخر' : 'Luxury';
    } else if (cat.contains('real') || cat.contains('عقار')) {
      return isArabic ? 'عقارات' : 'Real Estate';
    } else if (cat.contains('hotel') || cat.contains('فندق')) {
      return isArabic ? 'شقة فندقية' : 'Hotel Apartment';
    } else if (cat.contains('workspace') || cat.contains('عمل') || cat.contains('مكتب')) {
      return isArabic ? 'مكاتب عمل' : 'Workspaces';
    } else if (cat.contains('student') || cat.contains('طلاب')) {
      return isArabic ? 'سكن طلاب' : 'Student Housing';
    }
    return category;
  }

  String _formatPrice(dynamic priceVal) {
    if (priceVal == null) return '';
    final String pStr = priceVal.toString();
    final String formatted = pStr.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]},',
    );
    return '$formatted EGP';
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
