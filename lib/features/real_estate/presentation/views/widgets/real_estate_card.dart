import 'package:aqarat/core/app_services/remote_services/end_points.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/field_visibility.dart';
import 'package:aqarat/core/widgets/custom_cached_network_image.dart';
import 'package:aqarat/features/home/presentation/views/widgets/home_offer_badge.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    final double offerVal = property.offerPercentage is num
        ? (property.offerPercentage as num).toDouble()
        : (double.tryParse(property.offerPercentage.toString()) ?? 0.0);
    final bool showOffer = property.hasOffer && offerVal > 0;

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
              _buildPriceAndLocation(context),
              _buildSpecsBar(),
              if (showOffer)
                PositionedDirectional(
                  top: 0,
                  start: 0,
                  child: HomeOfferBadge(offerPercentage: offerVal),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (!hasText(property.imagePath)) {
      return Container(
        color: AppColors.primarySoft,
        child: Center(
          child: Icon(
            Icons.home_work_outlined,
            color: AppColors.primary,
            size: 48.sp,
          ),
        ),
      );
    }
    return CustomNetWorkImage(
      imageUrl: "${EndPoints.imageStorage}/${property.imagePath}",
      fit: BoxFit.cover,
      raduis: 0,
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
            Colors.black.withValues(alpha: 0.50),
          ],
          stops: const [0.0, 0.4, 1.0],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    final badgeLabel = hasText(property.listingType)
        ? property.listingType
        : (hasText(property.status) ? property.status : null);
    return PositionedDirectional(
      top: isGrid ? 8.h : 12.h,
      start: isGrid ? 8.w : 12.w,
      end: isGrid ? 8.w : 12.w,
      child: Row(
        mainAxisAlignment: badgeLabel == null
            ? MainAxisAlignment.end
            : MainAxisAlignment.spaceBetween,
        children: [
          if (badgeLabel != null) _buildStatusBadge(badgeLabel),
          _buildFavoriteButton(),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String label) {
    return Container(
      margin: EdgeInsetsDirectional.symmetric(vertical: 7.h),
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: isGrid ? 8.w : 12.w,
        vertical: isGrid ? 3.h : 6.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star_rounded,
            size: isGrid ? 15.sp : 17.sp,
            color: AppColors.secondary,
          ),
          SizedBox(width: 3.w),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isGrid ? 9.sp : 11.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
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
        padding: EdgeInsets.all(isGrid ? 5.w : 7.w),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(
          property.isFavorite
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          size: isGrid ? 15.sp : 18.sp,
          color: property.isFavorite
              ? AppColors.accentRed
              : Colors.white,
        ),
      ),
    );
  }

  bool get _hasVisibleSpecs =>
      hasCount(property.beds) || hasCount(property.baths) || property.area > 0;

  Widget _buildPriceAndLocation(BuildContext context) {
    final catLower = property.category.toLowerCase();
    final bool isRealEstate =
        catLower.contains('luxury') ||
        catLower.contains('real') ||
        catLower.isEmpty;

    // Show price for non-real estate items (e.g. Hotel Rooms, Workspaces in Special Offers)
    final bool showPrice = hasPriceText(property.price) && !isRealEstate;
    final String cityText = hasText(property.city)
        ? property.city
        : property.location;
    final bool showCity = hasText(cityText);
    final bool showCategory = hasText(property.category);

    if (!showPrice && !showCity && !showCategory) {
      return const SizedBox.shrink();
    }

    return PositionedDirectional(
      start: isGrid ? 8.w : 12.w,
      bottom: _hasVisibleSpecs ? (isGrid ? 38.h : 54.h) : (isGrid ? 8.h : 12.h),
      end: isGrid ? 8.w : 12.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Price at the top in Gold
          if (showPrice) ...[
            Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: isGrid ? 9.w : 11.w,
                vertical: isGrid ? 3.h : 5.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Text(
                _formatPrice(property.price),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isGrid ? 10.sp : 12.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.secondary, // Gold for price
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            SizedBox(height: 3.h),
          ],
          // 2. Category below price
          if (showCategory) ...[
            _buildCategoryBadge(context),
            SizedBox(height: 3.h),
          ],
          // 3. City below category
          if (showCity)
            Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: isGrid ? 8.w : 10.w,
                vertical: isGrid ? 3.h : 5.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    size: isGrid ? 11.sp : 13.sp,
                    color: Colors.white,
                  ),
                  SizedBox(width: 3.w),
                  Flexible(
                    child: Text(
                      cityText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: isGrid ? 9.sp : 11.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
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

  Widget _buildCategoryBadge(BuildContext context) {
    final String label = _getCategoryLabel(context, property.category);
    final IconData icon = _getCategoryIcon(property.category);

    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: isGrid ? 8.w : 10.w,
        vertical: isGrid ? 3.h : 5.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: isGrid ? 11.sp : 13.sp, color: Colors.white),
          SizedBox(width: 3.w),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isGrid ? 9.sp : 11.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white, // White text
              fontFamily: 'Cairo',
            ),
          ),
        ],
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
    } else if (cat.contains('workspace') ||
        cat.contains('عمل') ||
        cat.contains('مكتب')) {
      return isArabic ? 'مكاتب عمل' : 'Workspaces';
    } else if (cat.contains('student') || cat.contains('طلاب')) {
      return isArabic ? 'سكن طلاب' : 'Student Housing';
    }
    return category;
  }

  IconData _getCategoryIcon(String category) {
    final cat = category.toLowerCase();
    if (cat.contains('luxury')) {
      return Icons.diamond_outlined;
    } else if (cat.contains('real') || cat.contains('عقار')) {
      return Icons.home_work_rounded;
    } else if (cat.contains('hotel') || cat.contains('فندق')) {
      return Icons.hotel_rounded;
    } else if (cat.contains('workspace') ||
        cat.contains('عمل') ||
        cat.contains('مكتب')) {
      return Icons.business_center_rounded;
    } else if (cat.contains('student') || cat.contains('طلاب')) {
      return Icons.school_rounded;
    }
    return Icons.category_rounded;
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

  Widget _buildSpecsBar() {
    final specs = <Widget>[];
    if (hasCount(property.beds)) {
      specs.add(
        _buildSpecItem(icon: Icons.bed_outlined, text: '${property.beds} Bed'),
      );
    }
    if (hasCount(property.baths)) {
      specs.add(
        _buildSpecItem(
          icon: Icons.bathtub_outlined,
          text: '${property.baths} Bath',
        ),
      );
    }
    if (property.area > 0) {
      specs.add(
        _buildSpecItem(
          icon: Icons.square_foot_rounded,
          text: '${property.area.toInt()} sqm',
        ),
      );
    }
    if (specs.isEmpty) return const SizedBox.shrink();
    return PositionedDirectional(
      start: isGrid ? 8.w : 13.w,
      end: isGrid ? 8.w : 13.w,
      bottom: isGrid ? 6.h : 10.h,
      child: Container(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: isGrid ? 6.w : 12.w,
          vertical: isGrid ? 4.h : 6.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(isGrid ? 10.r : 14.r),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (var i = 0; i < specs.length; i++) ...[
                if (i > 0) _buildDivider(),
                specs[i],
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpecItem({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, size: isGrid ? 15.sp : 16.sp, color: Colors.white),
        SizedBox(width: 3.w),
        Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: isGrid ? 9.5.sp : 11.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 12.h,
      width: 1,
      color: Colors.white.withValues(alpha: 0.4),
    );
  }
}
