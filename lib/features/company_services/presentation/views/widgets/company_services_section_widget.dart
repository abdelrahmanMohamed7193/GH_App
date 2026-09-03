import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class CompanyServicesSectionWidget extends StatelessWidget {
  final List<ServiceModel>? services;
  final ValueChanged<ServiceModel>? onServiceTap;
  final VoidCallback? onSeeAllTap;

  const CompanyServicesSectionWidget({
    super.key,
    this.services,
    this.onServiceTap,
    this.onSeeAllTap,
  });

  static final List<ServiceModel> defaultServices = [
    const ServiceModel(
      id: 1,
      title: LangKeys.realEstate,
      value:  "Luxury",
      icon: 'real_estate',
      imagePath:
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=400&q=80',
    ),
    const ServiceModel(
      id: 2,
      title: LangKeys.hotelRooms,
      value:  "HotelRoom",
      icon: 'hotel',
      imagePath:
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=400&q=80',
    ),
    const ServiceModel(
      id: 3,
      title: LangKeys.studentHousing,
      value:  "StudentHousing",
      icon: 'student',
      imagePath:
          'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?auto=format&fit=crop&w=400&q=80',
    ),
    const ServiceModel(
      id: 4,
      title: LangKeys.workspaces,
      value:  "Workspace",
      icon: 'workspace',
      imagePath:
          'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=400&q=80',
    ),
    const ServiceModel(
      id: 5,
      title: LangKeys.companyFormation,
      value: "",
      icon: 'company',
      imagePath:
          'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=400&q=80',
    ),
    const ServiceModel(
      id: 6,
      title: LangKeys.listProperty,
      value: "",
      icon: 'list_property',
      imagePath:
          'https://images.unsplash.com/photo-1560518883-ce09059eeffa?auto=format&fit=crop&w=400&q=80',
    ),
  ];

  @Deprecated('Use defaultServices')
  static List<ServiceModel> get defaultCategories => defaultServices;

  @override
  Widget build(BuildContext context) {
    final list = (services != null && services!.isNotEmpty)
        ? services!
        : defaultServices;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                context.tr(LangKeys.ourServices),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
              ),
              InkWell(
                onTap: onSeeAllTap ?? () {},
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 4.w,
                    vertical: 2.h,
                  ),
                  child: Text(
                    context.tr(LangKeys.seeAll),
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
        SizedBox(height: 8.h),
        SizedBox(
          height: 120.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            itemCount: list.length,
            separatorBuilder: (_, _) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final service = list[index];
              return _buildServiceCard(context, service);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildServiceCard(BuildContext context, ServiceModel service) {
    return GestureDetector(
      onTap: () => onServiceTap?.call(service),
      child: SizedBox(
        width: 118.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 118.w,
              height: 88.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.07),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (service.imagePath != null &&
                        service.imagePath!.startsWith('http'))
                      CachedNetworkImage(
                        imageUrl: service.imagePath!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Container(color: Colors.white),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.primarySoft,
                          child: Icon(
                            _getServiceIcon(service.icon),
                            color: AppColors.primary,
                            size: 30.sp,
                          ),
                        ),
                      )
                    else
                      Container(
                        color: AppColors.primarySoft,
                        child: Icon(
                          _getServiceIcon(service.icon),
                          color: AppColors.primary,
                          size: 30.sp,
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
                        padding: EdgeInsets.all(7.w),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.4),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          _getServiceIcon(service.icon),
                          color: Colors.white,
                          size: 20.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              context.tr(service.title),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getServiceIcon(String? icon) {
    return switch (icon) {
      'real_estate' || 'luxury' || 'villa' => Icons.home_work_outlined,
      'hotel' || 'suite' || 'room' => Icons.bed_outlined,
      'student' || 'housing' => Icons.school_outlined,
      'workspace' || 'office' => Icons.business_center_outlined,
      'company' || 'corporate' => Icons.corporate_fare_outlined,
      'list_property' || 'sell_rent' || 'add_property' =>
        Icons.add_home_work_outlined,
      _ => Icons.business_outlined,
    };
  }
}
