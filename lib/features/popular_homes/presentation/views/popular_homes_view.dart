import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/constants/app_properties.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/popular_homes/presentation/views/widgets/popular_homes_app_bar.dart';
import 'package:aqarat/features/popular_homes/presentation/views/widgets/property_grid_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopularHomesView extends StatelessWidget {
  const PopularHomesView({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final hasDiscount = arguments is Map && arguments['hasDiscount'] == true;
    final properties = AppProperties.defaultProperties;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          PopularHomesAppBar(),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: GridView.builder(
                    key: ValueKey(hasDiscount),
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(top: 16.h, bottom: 24.h),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 14.h,
                      crossAxisSpacing: 14.w,
                      childAspectRatio: 0.68,
                    ),
                    itemCount: properties.length,
                    itemBuilder: (context, index) {
                      final property = properties[index];
                      return PropertyGridCard(
                        property: property,
                        onTap: () {
                          context.pushNamed(
                            Routes.popularHomeDetails,
                            arguments: property,
                          );
                        },
                        onFavoriteTap: () {},
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
