import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/layout/data/models/category_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class CategoriesSectionWidget extends StatelessWidget {
  final List<CategoryModel>? categories;
  final ValueChanged<CategoryModel>? onCategoryTap;

  const CategoriesSectionWidget({
    super.key,
    this.categories,
    this.onCategoryTap,
  });

  static final List<CategoryModel> defaultCategories = [
    const CategoryModel(
      id: 1,
      title: LangKeys.realEstate,
      icon: 'real_estate',
      imagePath:
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 2,
      title: LangKeys.hotelRooms,
      icon: 'hotel',
      imagePath:
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 3,
      title: LangKeys.studentHousing,
      icon: 'student',
      imagePath:
          'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 4,
      title: LangKeys.workspaces,
      icon: 'workspace',
      imagePath:
          'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 5,
      title: LangKeys.companyFormation,
      icon: 'company',
      imagePath:
          'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=400&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final list = (categories != null && categories!.isNotEmpty)
        ? categories!
        : defaultCategories;

    return SizedBox(
      height: 168.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
        itemCount: list.length,
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final category = list[index];
          return _buildCategoryCard(context, category);
        },
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, CategoryModel category) {
    return GestureDetector(
      onTap: () => onCategoryTap?.call(category),
      child: SizedBox(
        width: 125.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image with centered translucent icon box
            Container(
              width: 125.w,
              height: 110.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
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
                    // Category Image
                    if (category.imagePath != null &&
                        category.imagePath!.startsWith('http'))
                      CachedNetworkImage(
                        imageUrl: category.imagePath!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Container(color: Colors.white),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.primarySoft,
                          child: Icon(
                            _getCategoryIcon(category.icon),
                            color: AppColors.primary,
                            size: 32.sp,
                          ),
                        ),
                      )
                    else
                      Container(
                        color: AppColors.primarySoft,
                        child: Icon(
                          _getCategoryIcon(category.icon),
                          color: AppColors.primary,
                          size: 32.sp,
                        ),
                      ),

                    // Soft dark gradient overlay for better icon contrast
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.1),
                            Colors.black.withValues(alpha: 0.3),
                          ],
                        ),
                      ),
                    ),

                    // Centered semi-transparent icon box
                    Center(
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.4),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          _getCategoryIcon(category.icon),
                          color: Colors.white,
                          size: 22.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 8.h),

            // Category Title (Localized)
            Text(
              category.title.tr(),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
                height: 1.25,
              ),
            ),
          ],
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
