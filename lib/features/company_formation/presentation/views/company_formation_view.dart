import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/constants/app_properties.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:aqarat/features/popular_homes/presentation/views/widgets/property_grid_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompanyFormationView extends StatelessWidget {
  const CompanyFormationView({super.key});

  @override
  Widget build(BuildContext context) {
    final service = ModalRoute.of(context)!.settings.arguments as ServiceModel?;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          _buildAppBar(context, service),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(top: 16.h, bottom: 24.h),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 14.h,
                      crossAxisSpacing: 14.w,
                      childAspectRatio: 0.68,
                    ),
                    itemCount: AppProperties.defaultProperties.length,
                    itemBuilder: (context, index) {
                      final property = AppProperties.defaultProperties[index];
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

  Widget _buildAppBar(BuildContext context, ServiceModel? service) {
    final title = service?.title.tr() ?? 'Company Formation';
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 48.h, 16.w, 16.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: const BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.split('\n').first,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '${AppProperties.defaultProperties.length} properties',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: const BoxDecoration(
              color: AppColors.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.filter_list_rounded,
              size: 18.sp,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
