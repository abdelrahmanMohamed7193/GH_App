import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../data/models/properties_details_model.dart';

class DetailsImageHeader extends StatelessWidget {
  final PropertiesDetailsModel property;
  final VoidCallback onBackTap;
  final VoidCallback onFavoriteTap;
  final bool isFavorite;

  const DetailsImageHeader({
    super.key,
    required this.property,
    required this.onBackTap,
    required this.onFavoriteTap,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 360.h,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.primaryDark,
      leading: _CircleButton(
        icon: Icons.arrow_back_ios_new_rounded,
        onTap: onBackTap,
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: _CircleButton(
            icon: isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            color: isFavorite ? AppColors.error : null,
            onTap: onFavoriteTap,
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl:property.imageUrls!.isNotEmpty ?  property.imageUrls!.first : "",
              fit: BoxFit.cover,
              placeholder: (_, _) => Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(color: Colors.white),
              ),
              errorWidget: (_, _, _) => Container(
                color: AppColors.primarySoft,
                child: Icon(
                  Icons.home_work_outlined,
                  color: AppColors.primary,
                  size: 60.sp,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.2),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.4),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  const _CircleButton({required this.icon, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(8.w),
        padding: EdgeInsets.all(8.w),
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
        child: Icon(icon, size: 20.sp, color: color ?? AppColors.textPrimary),
      ),
    );
  }
}
