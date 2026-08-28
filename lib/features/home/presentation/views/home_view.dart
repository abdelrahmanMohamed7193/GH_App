import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/home/presentation/views/widgets/categories_section_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/home_search_bar_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/popular_homes_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../layout/presentation/views/widgets/sell_rent_banner_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 12.h, bottom: 6.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Search Bar Section (Fixed at top)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            child: const HomeSearchBarWidget(),
          ),
          SizedBox(height: 12.h),

          // 2. Categories Section (Fixed at top)
          CategoriesSectionWidget(
            onSeeAllTap: () {
              context.pushNamed(Routes.categories);
            },
            onCategoryTap: (category) {
              context.pushNamed(Routes.categoryProperties, arguments: category);
            },
          ),
          SizedBox(height: 3.h),

          // 3. Popular Homes Section (Expanded to take remaining screen space)
          Expanded(
            child: PopularHomesSectionWidget(
              onPropertyTap: (property) {
                context.pushNamed(
                  Routes.popularHomeDetails,
                  arguments: property,
                );
              },
              onSeeAllTap: () {
                context.pushNamed(
                  Routes.popularHomes,
                  arguments: const {'hasDiscount': true},
                );
              },
            ),
          ),
          SizedBox(height: 7.h),

          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            child: SellRentBannerWidget(),
          ),
        ],
      ),
    );
  }
}
