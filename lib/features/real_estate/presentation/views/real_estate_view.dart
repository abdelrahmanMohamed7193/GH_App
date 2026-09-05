import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/constants/app_properties.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/real_estate_card.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RealEstateView extends StatelessWidget {
  final bool showOffersOnly;
  const RealEstateView({super.key, this.showOffersOnly = false});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    bool effectiveShowOffers = showOffersOnly;
    ServiceModel? service;
    if (args is Map && args['showOffersOnly'] == true) {
      effectiveShowOffers = true;
      if (args['service'] is ServiceModel) service = args['service'] as ServiceModel;
    } else if (args is ServiceModel) {
      service = args;
    } else if (args is bool) {
      effectiveShowOffers = args;
    }

    final properties = effectiveShowOffers
        ? AppProperties.defaultProperties
            .where((p) => p.hasOffer)
            .toList()
        : AppProperties.defaultProperties;

    return BlocProvider<FavCubit>(
      create: (context) => getIt<FavCubit>(),
      child: FavoritesLoader(
        child: Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: Column(
            children: [
              _buildAppBar(context, service, properties.length),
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
                          childAspectRatio: 0.63,
                        ),
                        itemCount: properties.length,
                        itemBuilder: (context, index) {
                          final property = properties[index];
                          return BlocBuilder<FavCubit, FavState>(
                            builder: (context, favState) {
                              final favCubit = context.read<FavCubit>();
                              final isFav = favCubit.isFavorite(property.id);

                              return RealEstateCard(
                                property: property.copyWith(isFavorite: isFav),
                                isGrid: true,
                                onTap: () {
                                  context.pushNamed(
                                    Routes.popularHomeDetails,
                                    arguments: {
                                      'propertyId': property.id,
                                    },
                                  );
                                },
                                onFavoriteTap: () {
                                  favCubit.toggleFavorite(
                                    FavModel(
                                      id: property.id,
                                      title: property.location,
                                      status: property.status,
                                      price: property.price,
                                      city: property.location,
                                    ),
                                  );
                                },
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
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, ServiceModel? service, int count) {
    final title = service != null ? context.tr(service.title) : 'Real Estate';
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
                  context.tr(LangKeys.propertiesCount,
                      namedArgs: {'count': count.toString()}),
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
