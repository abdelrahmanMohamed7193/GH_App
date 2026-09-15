import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/properties/data/models/properties_model.dart';
import 'package:aqarat/features/properties/presentation/widgets/category_section_body.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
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

    return BlocProvider<FavCubit>.value(
      value: getIt<FavCubit>(),
      child: FavoritesLoader(
        child: Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: CategorySectionBody(
            category: 'Luxury',
            showOffersOnly: effectiveShowOffers,
            childAspectRatio: 0.63,
            appBarBuilder: (ctx, count) => _buildAppBar(ctx, service, count),
            cardBuilder: (ctx, item) {
              return BlocBuilder<FavCubit, FavState>(
                builder: (ctx, favState) {
                  final favCubit = ctx.read<FavCubit>();
                  final mapped = PropertyModel.fromItems(item);
                  final isFav = favCubit.isFavorite(mapped.id);

                  return RealEstateCard(
                    property: mapped.copyWith(isFavorite: isFav),
                    isGrid: true,
                    onTap: () {
                      if (item.id == null) return;
                      ctx.pushNamed(
                        Routes.popularHomeDetails,
                        arguments: {
                          'propertyId': item.id,
                        },
                      );
                    },
                    onFavoriteTap: () {
                      favCubit.toggleFavorite(
                        _toFavModel(item),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  FavModel _toFavModel(Items item) {
    return FavModel(
      id: item.id,
      title: item.title,
      description: item.description,
      category: item.category,
      status: item.status,
      price: item.price,
      city: item.city,
      address: item.address,
      areaInMeters: item.areaInMeters,
      createdAt: item.createdAt,
      imageUrls: item.imageUrls?.map((e) => e.toString()).toList(),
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
                  LangKeys.realEstate.tr(),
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
