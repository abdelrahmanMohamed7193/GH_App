import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/layout/data/models/category_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class CategoriesSectionWidget extends StatelessWidget {
  final List<CategoryModel>? categories;
  final ValueChanged<CategoryModel>? onCategoryTap;
  final VoidCallback? onSeeAllTap;

  const CategoriesSectionWidget({
    super.key,
    this.categories,
    this.onCategoryTap,
    this.onSeeAllTap,
  });

  static final List<CategoryModel> defaultCategories = [
    const CategoryModel(
      id: 1,
      title: 'Real Estate\nعقارات',
      icon: 'real_estate',
      imagePath:
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 2,
      title: 'Hotel Rooms\nغرف فندقية',
      icon: 'hotel',
      imagePath:
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 3,
      title: 'Student Housing\nسكن طلاب',
      icon: 'student',
      imagePath:
          'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 4,
      title: 'Workspaces\nمساحات عمل',
      icon: 'workspace',
      imagePath:
          'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=400&q=80',
    ),
    const CategoryModel(
      id: 5,
      title: 'Company Formation\nتأسيس الشركات',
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

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Categories',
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
        SizedBox(height: 12.h),
        SizedBox(
          height: 168.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: list.length,
            separatorBuilder: (_, _) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final category = list[index];
              return _buildCategoryCard(context, category);
            },
          ),
        ),
      ],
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
            Text(
              category.title,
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
