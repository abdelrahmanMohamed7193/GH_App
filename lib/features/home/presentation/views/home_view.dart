import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/presentation/views/widgets/company_services_section_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/home_search_bar_widget.dart';
import 'package:aqarat/features/layout/presentation/view_model/layout_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_states.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/special_offers_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:aqarat/features/home/presentation/views/widgets/sell_rent_banner_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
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
              context.pushNamed(Routes.properties,arguments: {
                "categoryName" : service.title,
                "value" : service.value,
              });
              // context.pushNamed(
              //   _getRouteForServiceId(service.id),
              //   arguments: service,
              // );
            },
          ),
          SizedBox(height: 3.h),

          // 3. Special Offers Section (Expanded to take remaining screen space)
          Expanded(
            child: BlocBuilder<PropertiesCubit, PropertiesState>(
              builder: (context, state) {
                final properties = context
                    .read<PropertiesCubit>()
                    .properties
                    .map((item) => PropertyModel.fromItems(item))
                    .toList();

                return SpecialOffersSectionWidget(
                  properties: properties,
                  onPropertyTap: (property) {
                    context.pushNamed(
                      Routes.popularHomeDetails,
                      arguments: {
                        'propertyId': property.id,
                      },
                    );
                  },
                  onSeeAllTap: () {
                    context.pushNamed(
                      Routes.realEstate,
                      arguments: const {'showOffersOnly': true},
                    );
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
                // Find List Property service (id 6) from defaultServices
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
}
