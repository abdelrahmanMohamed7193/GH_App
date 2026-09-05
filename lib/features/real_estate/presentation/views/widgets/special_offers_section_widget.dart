import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/constants/app_properties.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/home/presentation/views/widgets/home_offer_badge.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/real_estate_card.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecialOffersSectionWidget extends StatelessWidget {
  final List<PropertyModel>? properties;
  final ValueChanged<PropertyModel>? onPropertyTap;
  final ValueChanged<PropertyModel>? onFavoriteTap;
  final VoidCallback? onSeeAllTap;
  final bool isExpanded;

  const SpecialOffersSectionWidget({
    super.key,
    this.properties,
    this.onPropertyTap,
    this.onFavoriteTap,
    this.onSeeAllTap,
    this.isExpanded = true,
  });

  @override
  Widget build(BuildContext context) {
    final list = (properties != null && properties!.isNotEmpty)
        ? properties!
        : AppProperties.defaultProperties;

    return BlocProvider<FavCubit>.value(
      value: getIt<FavCubit>(),
      child: FavoritesLoader(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    context.tr(LangKeys.popularHomes),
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
            if (isExpanded)
              Expanded(
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsetsDirectional.only(
                    start: 16.w,
                    end: 16.w,
                    bottom: 4.h,
                  ),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => SizedBox(width: 14.w),
                  itemBuilder: (context, index) {
                    final property = list[index];
                    return _buildOfferPropertyCard(property);
                  },
                ),
              )
            else
              SizedBox(
                height: 250.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => SizedBox(width: 14.w),
                  itemBuilder: (context, index) {
                    final property = list[index];
                    return _buildOfferPropertyCard(property);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOfferPropertyCard(PropertyModel property) {
    return SizedBox(
      width: 260.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            BlocBuilder<FavCubit, FavState>(
              builder: (context, favState) {
                final favCubit = context.read<FavCubit>();
                return RealEstateCard(
                  property: property.copyWith(
                    isFavorite: favCubit.isFavorite(property.id),
                  ),
                  onTap: () => onPropertyTap?.call(property),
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
            ),
            if (property.offerPercentage != 0.0)
              PositionedDirectional(
                top: 0,
                start: 0,
                child: HomeOfferBadge(
                  offerPercentage: property.offerPercentage,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
