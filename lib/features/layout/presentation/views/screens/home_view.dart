import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/layout/presentation/views/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  final List<Map<String, String>> _categories = const [
    {'title': 'شقة', 'icon': 'apartment'},
    {'title': 'فيلا', 'icon': 'villa'},
    {'title': 'مكتب', 'icon': 'office'},
    {'title': 'أرض', 'icon': 'land'},
  ];

  final List<Map<String, String>> _properties = const [
    {
      'title': 'شقة للبيع في الرياض',
      'location': 'الرياض، حي النرجس',
      'price': '850,000 ر.س',
    },
    {
      'title': 'فيلا للإيجار',
      'location': 'جدة، حي الشاطئ',
      'price': '120,000 ر.س / سنوياً',
    },
    {
      'title': 'مكتب تجاري',
      'location': 'الدمام، وسط المدينة',
      'price': '450,000 ر.س',
    },
    {
      'title': 'أرض سكنية',
      'location': 'مكة، حي العزيزية',
      'price': '600,000 ر.س',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHero(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                Text(
                  'عقارات مميزة',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 12.h),
                SizedBox(
                  height: 90.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => SizedBox(width: 12.w),
                    itemBuilder: (context, index) {
                      final item = _categories[index];
                      return _buildCategoryItem(item['title']!, item['icon']!);
                    },
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  'أحدث العروض',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 12.h),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: _properties.length,
                  itemBuilder: (context, index) {
                    final p = _properties[index];
                    return PropertyCard(
                      title: p['title']!,
                      location: p['location']!,
                      price: p['price']!,
                    );
                  },
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 28.h),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28.r),
          bottomRight: Radius.circular(28.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'مرحباً بك في عقارات',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.onPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'ابحث عن عقارك المثالي',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textWhite,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.textWhite,
              borderRadius: BorderRadius.circular(14.r),
              boxShadow: AppColors.softShadow,
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: AppColors.grey400, size: 22.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    'ابحث عن شقة، فيلا، أو مكتب',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textHint,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    gradient: AppColors.secondaryGradient,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(Icons.tune, color: AppColors.textWhite, size: 18.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String title, String icon) {
    final IconData iconData = switch (icon) {
      'apartment' => Icons.apartment_outlined,
      'villa' => Icons.villa_outlined,
      'office' => Icons.business_center_outlined,
      _ => Icons.landscape_outlined,
    };

    return Container(
      width: 80.w,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, size: 24.sp, color: AppColors.primary),
          ),
          SizedBox(height: 8.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }
}
