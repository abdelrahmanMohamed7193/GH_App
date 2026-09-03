import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:aqarat/features/company_services/presentation/views/widgets/company_services_section_widget.dart';
import 'package:aqarat/features/company_services/presentation/views/widgets/service_grid_card.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllCompanyServicesView extends StatelessWidget {
  const AllCompanyServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          _buildAppBar(context),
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
                      childAspectRatio: 0.85,
                    ),
                    itemCount: CompanyServicesSectionWidget.defaultServices.length,
                    itemBuilder: (context, index) {
                      final ServiceModel category =
                          CompanyServicesSectionWidget.defaultServices[index];
                      return ServiceGridCard(
                        category: category,
                        onTap: () {
                          context.pushNamed(
                            _getRouteForServiceId(category.id),
                            arguments: category,
                          );
                        },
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

  String _getRouteForServiceId(int id) {
    switch (id) {
      case 1:
        return Routes.realEstate;
      case 2:
        return Routes.hotelRooms;
      case 3:
        return Routes.studentHousing;
      case 4:
        return Routes.workspaces;
      case 5:
        return Routes.companyFormation;
      case 6:
        return Routes.listProperty;
      default:
        return Routes.realEstate;
    }
  }

  Widget _buildAppBar(BuildContext context) {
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
            child: Text(
              context.tr(LangKeys.allServices),
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          Text(
            '${CompanyServicesSectionWidget.defaultServices.length} ${context.tr(LangKeys.services)}',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textSecondary,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }
}
