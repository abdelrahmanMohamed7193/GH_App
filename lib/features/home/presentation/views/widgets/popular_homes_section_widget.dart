import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/constants/app_properties.dart';
import 'package:aqarat/core/widgets/property_horizontal_card.dart';
import 'package:aqarat/features/layout/data/models/property_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

  @override
  Widget build(BuildContext context) {
    final list = (properties != null && properties!.isNotEmpty)
        ? properties!
        : AppProperties.defaultProperties;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Popular Homes',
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
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Text(
                    'See all',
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
        SizedBox(
          height: 275.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: list.length,
            separatorBuilder: (_, _) => SizedBox(width: 14.w),
            itemBuilder: (context, index) {
              final property = list[index];
              return PropertyHorizontalCard(
                property: property,
                onTap: () => onPropertyTap?.call(property),
                onFavoriteTap: () => onFavoriteTap?.call(property),
              );
            },
          ),
        ),
      ],
    );
  }
}
