import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/core/utils/field_visibility.dart';
import 'package:aqarat/core/utils/services_navigation_handler.dart';
import 'package:aqarat/features/company_services/presentation/views/widgets/company_services_section_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/home_search_bar_widget.dart';
import 'package:aqarat/features/home/presentation/views/widgets/sell_rent_banner_widget.dart';
import 'package:aqarat/features/layout/presentation/view_model/layout_cubit.dart';
import 'package:aqarat/features/properties/data/models/properties_model.dart';
import 'package:aqarat/features/properties/data/repos/properties_repos_impl.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_states.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/special_offers_section_widget.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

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

  /// Dedicated cubit instance for the home offers, isolated from the
  /// shared one so other screens (categories, filters, search) can never
  /// wipe or replace the home data while navigating back and forth.
  late final PropertiesCubit _homeCubit;

  /// Last successfully loaded offers, kept as a stable fallback so the
  /// section doesn't blink out during this cubit's own refresh cycles.
  List<PropertyModel> _lastOffers = const [];

  /// Last successfully loaded Luxury items ("category": "Luxury"),
  /// shown in its own section under Special Offers.
  List<PropertyModel> _lastLuxury = const [];

  @override
  void initState() {
    super.initState();
    _homeCubit = PropertiesCubit(getIt.get<PropertiesRepoImpl>())
      ..getAllProperties();
  }

  @override
  void dispose() {
    _homeCubit.close();
    super.dispose();
  }

  /// Filters items with an active offer and sorts them so the biggest
  /// discount ([offerPercentage]) comes first.
  List<PropertyModel> _filterAndSortOffers(List<Items> all) {
    return all
        .where(
          (item) => (item.hasOffer ?? false) && hasAmount(item.offerPercentage),
        )
        .map((item) => PropertyModel.fromItems(item))
        .toList()
      ..sort((a, b) => b.offerPercentage.compareTo(a.offerPercentage));
  }

  /// Filters items whose API `"category"` is Luxury.
  List<PropertyModel> _filterLuxury(List<Items> all) {
    return all
        .where(
          (item) =>
              (item.category ?? '').toLowerCase().contains('luxury'),
        )
        .map((item) => PropertyModel.fromItems(item))
        .toList();
  }

  /// Stable placeholder shown only on the very first load, matching the
  /// section layout so nothing jumps when the real offers arrive.
  Widget _buildOffersShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shimmerBox(width: 120.w, height: 18.h),
              _shimmerBox(width: 60.w, height: 14.h),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14.w,
              mainAxisSpacing: 14.h,
              childAspectRatio: 0.63,
            ),
            itemCount: 4,
            itemBuilder: (_, _) =>
                _shimmerBox(width: double.infinity, height: 180.h),
          ),
        ),
      ],
    );
  }

  Widget _shimmerBox({required double width, required double height}) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceVariant,
      highlightColor: AppColors.surface,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(
      context,
    ); // 2. ضروري جداً استدعاء super.build للحفاظ على الـ KeepAlive

    return Padding(
      padding: EdgeInsetsDirectional.only(top: 5.h, bottom: 0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Search Bar Section (Fixed at top)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 15.w),
            child: HomeSearchBarWidget(
              readOnly: true,
              onTap: () {
                context.read<LayoutCubit>().changeBottomNav(1, context);
              },
            ),
          ),
          SizedBox(height: 4.h),

          // 2. Middle Scrollable Area (Starts from Company Services through Special Offers)
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await _homeCubit.refreshProperties();
              },
              color: AppColors.primary,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CompanyServicesSectionWidget(
                      onSeeAllTap: () {
                        context.pushNamed(Routes.allCompanyServices);
                      },
                      onServiceTap: (service) {
                        ServicesNavigationHandler.handleServiceNavigation(
                          context,
                          service,
                        );
                      },
                    ),
                    SizedBox(height: 8.h),

                    // 3. Special Offers Section
                    BlocProvider.value(
                      value: _homeCubit,
                      child: BlocBuilder<PropertiesCubit, PropertiesState>(
                        builder: (context, state) {
                          if (state is PropertiesLoading) {
                            return _buildOffersShimmer();
                          }

                          final offers = _filterAndSortOffers(
                            context.read<PropertiesCubit>().properties,
                          );
                          if (offers.isNotEmpty) _lastOffers = offers;
                          final display = offers.isNotEmpty
                              ? offers
                              : _lastOffers;

                          if (display.isEmpty) {
                            return const SizedBox.shrink();
                          }

                          return SpecialOffersSectionWidget(
                            isScrollable: false,
                            properties: display,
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
                    SizedBox(height: 8.h),

                    // 4. Luxury Section ("category": "Luxury") under Special Offers.
                    // Same RealEstateCard used in PropertiesView, vertical scroll
                    // with the parent SingleChildScrollView (isScrollable: false).
                    BlocProvider.value(
                      value: _homeCubit,
                      child: BlocBuilder<PropertiesCubit, PropertiesState>(
                        builder: (context, state) {
                          if (state is PropertiesLoading &&
                              _lastLuxury.isEmpty) {
                            return const SizedBox.shrink();
                          }

                          final luxury = _filterLuxury(
                            context.read<PropertiesCubit>().properties,
                          );
                          if (luxury.isNotEmpty) _lastLuxury = luxury;
                          final display = luxury.isNotEmpty
                              ? luxury
                              : _lastLuxury;

                          if (display.isEmpty) {
                            return const SizedBox.shrink();
                          }

                          return SpecialOffersSectionWidget(
                            isScrollable: false,
                            titleKey: LangKeys.realEstate,
                            properties: display,
                            onPropertyTap: (property) {
                              context.pushNamed(
                                Routes.popularHomeDetails,
                                arguments: {'propertyId': property.id},
                              );
                            },
                            onSeeAllTap: () {
                              final service =
                                  CompanyServicesSectionWidget.defaultServices
                                      .firstWhere((s) => s.id == 1);
                              ServicesNavigationHandler.handleServiceNavigation(
                                context,
                                service,
                              );
                            },
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
            ),
          ),

          // 4. Fixed Bottom "Sell or Rent" Container (Pinned above BottomNavigationBar)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(15.w, 2.h, 15.w, 0),
            child: SellRentBannerWidget(
              onListNowTap: () {
                final service = CompanyServicesSectionWidget.defaultServices
                    .firstWhere((s) => s.id == 6);
                ServicesNavigationHandler.handleServiceNavigation(
                  context,
                  service,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
