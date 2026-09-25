import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_cached_network_image.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
      value: "Luxury",
      icon: 'real_estate',
      imagePath:
          'https://images.unsplash.com/photo-1613977257363-707ba9348227?auto=format&fit=crop&w=600&q=80',
    ),
    const ServiceModel(
      id: 2,
      title: LangKeys.hotelRooms,
      value: "HotelRoom",
      icon: 'hotel',
      imagePath:
          'https://images.unsplash.com/photo-1618773928121-c32242e63f39?auto=format&fit=crop&w=600&q=80',
    ),
    const ServiceModel(
      id: 3,
      title: LangKeys.studentHousing,
      value: "StudentHousing",
      icon: 'student',
      imagePath:
          'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?auto=format&fit=crop&w=600&q=80',
    ),
    const ServiceModel(
      id: 4,
      title: LangKeys.workspaces,
      value: "Workspace",
      icon: 'workspace',
      imagePath:
          'https://images.unsplash.com/photo-1527192491265-7e15c55b1ed2?auto=format&fit=crop&w=600&q=80',
    ),
    const ServiceModel(
      id: 5,
      title: LangKeys.companyFormation,
      value: "",
      icon: 'company',
      imagePath:
          'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=600&q=80',
    ),
    const ServiceModel(
      id: 6,
      title: LangKeys.listProperty,
      value: "",
      icon: 'list_property',
      imagePath:
          'https://images.unsplash.com/photo-1560518883-ce09059eeffa?auto=format&fit=crop&w=600&q=80',
    ),
  ];

  @Deprecated('Use defaultServices')
  static List<ServiceModel> get defaultCategories => defaultServices;

  @override
  Widget build(BuildContext context) {
    final list = (services != null && services!.isNotEmpty)
        ? services!
        : defaultServices;

    // Filter to hide Student Housing (id: 3) and List Property (id: 6) from main Home services UI grid
    final visibleServices = list.where((s) => s.id != 3 && s.id != 6).toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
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
        SizedBox(height: 5.h),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 14.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 6.w,
              mainAxisSpacing: 6.h,
              childAspectRatio: 1.45,
            ),
            itemCount: visibleServices.length,
            itemBuilder: (context, index) {
              final service = visibleServices[index];
              return _buildModernServiceCard(context, service);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildModernServiceCard(BuildContext context, ServiceModel service) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onServiceTap?.call(service),
          borderRadius: BorderRadius.circular(16.r),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (service.imagePath != null && service.imagePath!.isNotEmpty)
                  if (service.imagePath!.startsWith('http'))
                    CustomNetWorkImage(
                      imageUrl: service.imagePath!,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      raduis: 0,
                    )
                  else
                    Image.asset(
                      service.imagePath!,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          Container(color: AppColors.primarySoft),
                    )
                else
                  Container(color: AppColors.primarySoft),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.15),
                        Colors.black.withValues(alpha: 0.72),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          _getServiceIcon(service.icon),
                          color: Colors.white,
                          size: 18.sp,
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          context.tr(service.title),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'Cairo',
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getServiceIcon(String? icon) {
    return switch (icon) {
      'real_estate' || 'luxury' || 'villa' => Icons.home_work_outlined,
      'hotel' || 'suite' || 'room' => Icons.apartment_rounded,
      'student' || 'housing' => Icons.school_outlined,
      'workspace' || 'office' => Icons.business_center_outlined,
      'company' || 'corporate' => Icons.corporate_fare_outlined,
      'list_property' ||
      'sell_rent' ||
      'add_property' => Icons.add_home_work_outlined,
      _ => Icons.business_outlined,
    };
  }
}
