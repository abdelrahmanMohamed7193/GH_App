import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/presentation/views/widgets/company_services_section_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/home_search_bar_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/sell_rent_banner_widget.dart';
import 'package:aqarat/features/layout/presentation/view_model/layout_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_states.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/special_offers_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

// 1. إضافة AutomaticKeepAliveClientMixin لحفظ حالة الشاشة ومنع تدميرها أثناء التنقل
class _HomeViewState extends State<HomeView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true; // تثبيت حالة الشاشة

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = context.read<PropertiesCubit>();
      if (cubit.properties.isEmpty) {
        cubit.getAllProperties();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(
      context,
    ); // 2. ضروري جداً استدعاء super.build للحفاظ على الـ KeepAlive

    return Padding(
      padding: EdgeInsetsDirectional.only(top: 12.h, bottom: 6.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Search Bar Section (Fixed at top)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            child: HomeSearchBarWidget(
              readOnly: true,
              onTap: () {
                context.read<LayoutCubit>().changeBottomNav(1, context);
              },
            ),
          ),
          SizedBox(height: 12.h),

          // 2. Company Services Section (Fixed at top)
          CompanyServicesSectionWidget(
            onSeeAllTap: () {
              context.pushNamed(Routes.allCompanyServices);
            },
            onServiceTap: (service) {
              context.pushNamed(
                Routes.properties,
                arguments: {
                  "categoryName": service.title,
                  "value": service.value,
                },
              );
            },
          ),
          SizedBox(height: 3.h),

          // 3. Special Offers Section
          Expanded(
            child: BlocBuilder<PropertiesCubit, PropertiesState>(
              builder: (context, state) {
                final allProperties = context
                    .read<PropertiesCubit>()
                    .properties;

                // التصفية الآمنة للعروض
                final specialOfferProperties = allProperties
                    .where((item) {
                      final double offer = (item.offerPercentage is num)
                          ? (item.offerPercentage as num).toDouble()
                          : double.tryParse(
                                  item.offerPercentage?.toString() ?? '',
                                ) ??
                                0.0;
                      return (item.hasOffer == true) && (offer > 0.0);
                    })
                    .map((item) => PropertyModel.fromItems(item))
                    .toList();

                return SpecialOffersSectionWidget(
                  properties: specialOfferProperties,
                  onPropertyTap: (property) {
                    context.pushNamed(
                      Routes.popularHomeDetails,
                      arguments: {'propertyId': property.id},
                    );
                  },
                  onSeeAllTap: () {
                    context.pushNamed(Routes.specialOffers);
                  },
                );
              },
            ),
          ),
          SizedBox(height: 7.h),

          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            child: SellRentBannerWidget(
              onListNowTap: () {
                final service = CompanyServicesSectionWidget.defaultServices
                    .firstWhere((s) => s.id == 6);
                context.pushNamed(Routes.listProperty, arguments: service);
              },
            ),
          ),
        ],
      ),
    );
  }
}
