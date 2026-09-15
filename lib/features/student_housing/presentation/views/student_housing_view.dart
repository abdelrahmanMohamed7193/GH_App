import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:aqarat/features/popular_homes/presentation/views/widgets/property_grid_card.dart';
import 'package:aqarat/features/properties/presentation/widgets/category_section_body.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentHousingView extends StatelessWidget {
  const StudentHousingView({super.key});

  @override
  Widget build(BuildContext context) {
    final service = ModalRoute.of(context)!.settings.arguments as ServiceModel?;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: CategorySectionBody(
        category: 'StudentHousing',
        childAspectRatio: 0.68,
        appBarBuilder: (ctx, count) => _buildAppBar(ctx, service, count),
        cardBuilder: (ctx, item) {
          return PropertyGridCard(
            property: PropertyModel.fromItems(item),
            onTap: () {
              if (item.id == null) return;
              ctx.pushNamed(
                Routes.popularHomeDetails,
                arguments: {'propertyId': item.id},
              );
            },
            onFavoriteTap: () {},
          );
        },
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, ServiceModel? service, int count) {
    final title = service?.title.tr() ?? 'Student Housing';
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
                  '$count properties',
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
