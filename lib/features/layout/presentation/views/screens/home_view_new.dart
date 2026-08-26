import 'package:aqarat/features/layout/presentation/views/widgets/categories_section_widget.dart';
import 'package:aqarat/features/layout/presentation/views/widgets/home_search_bar_widget.dart';
import 'package:aqarat/features/layout/presentation/views/widgets/popular_homes_section_widget.dart';
import 'package:aqarat/features/layout/presentation/views/widgets/sell_rent_banner_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeViewNew extends StatelessWidget {
  const HomeViewNew({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(top: 16.h, bottom: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Search Bar Section (Search input & Filter button)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: const HomeSearchBarWidget(),
          ),
          SizedBox(height: 22.h),

          // 2. Categories Section (Horizontal list with 2.5 cards peeking & Auto-Scroll)
          const CategoriesSectionWidget(),
          SizedBox(height: 24.h),

          // 3. Popular Homes Section (Header + Cards with Badges & Specs)
          const PopularHomesSectionWidget(),
          SizedBox(height: 24.h),

          // 4. Sell/Rent CTA Banner
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: const SellRentBannerWidget(),
          ),
        ],
      ),
    );
  }
}
