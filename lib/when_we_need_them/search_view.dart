import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_text_field.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  final List<Map<String, String>> _results = const [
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
    {
      'title': 'شقة للإيجار',
      'location': 'الخبر، حي الراكة',
      'price': '55,000 ر.س / سنوياً',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            hintText: 'ابحث عن عقار، مدينة، أو منطقة',
            prefixIcon: Icons.search,
            onChanged: (_) {},
          ),
          SizedBox(height: 12.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('الكل', true),
                _buildFilterChip('للبيع', false),
                _buildFilterChip('للإيجار', false),
                _buildFilterChip('شقق', false),
                _buildFilterChip('فلل', false),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _results.length,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final p = _results[index];
              return PropertyCard(
                title: p['title']!,
                location: p['location']!,
                price: p['price']!,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool selected) {
    return Container(
      margin: EdgeInsets.only(left: 8.w),
      child: Chip(
        label: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            fontFamily: 'Cairo',
            color: selected ? AppColors.textWhite : AppColors.textSecondary,
          ),
        ),
        backgroundColor: selected ? AppColors.secondary : AppColors.grey100,
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
      ),
    );
  }
}
