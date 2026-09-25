import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ServiceGridCard extends StatelessWidget {
  final ServiceModel category;
  final VoidCallback onTap;

  const ServiceGridCard({
    super.key,
    required this.category,
    required this.onTap,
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
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackgroundImage(),
              _buildGradientOverlay(),
              _buildIconCenter(),
              _buildTitle(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundImage() {
    if (category.imagePath != null && category.imagePath!.isNotEmpty) {
      if (category.imagePath!.startsWith('http')) {
        return CachedNetworkImage(
          imageUrl: category.imagePath!,
          fit: BoxFit.cover,
          placeholder: (_, _) => Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(color: Colors.white),
          ),
          errorWidget: (_, _, _) => _buildPlaceholder(),
        );
      } else {
        return Image.asset(
          category.imagePath!,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _buildPlaceholder(),
        );
      }
    }
    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppColors.primarySoft,
      child: Center(
        child: Icon(
          _getCategoryIcon(category.icon),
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
            Colors.black.withValues(alpha: 0.1),
            Colors.black.withValues(alpha: 0.5),
          ],
        ),
      ),
    );
  }

  Widget _buildIconCenter() {
    return Center(
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.4),
            width: 1.5,
          ),
        ),
        child: Icon(
          _getCategoryIcon(category.icon),
          color: Colors.white,
          size: 28.sp,
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
          ),
        ),
        child: Text(
          context.tr(category.title),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Cairo',
            height: 1.2,
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String? icon) {
    return switch (icon) {
      'real_estate' || 'luxury' || 'villa' => Icons.home_work_outlined,
      'hotel' || 'suite' || 'room' => Icons.bed_outlined,
      'student' || 'housing' => Icons.school_outlined,
      'workspace' || 'office' => Icons.business_center_outlined,
      'company' || 'corporate' => Icons.corporate_fare_outlined,
      _ => Icons.business_outlined,
    };
  }
}
