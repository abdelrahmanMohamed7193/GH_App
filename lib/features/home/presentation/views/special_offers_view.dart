import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/properties/data/repos/properties_repos_impl.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_states.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/real_estate_card.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecialOffersView extends StatefulWidget {
  const SpecialOffersView({super.key});

  @override
  State<SpecialOffersView> createState() => _SpecialOffersViewState();
}

class _SpecialOffersViewState extends State<SpecialOffersView> {
  /// Dedicated cubit instance so this page always shows the full,
  /// unfiltered offers list regardless of other screens' filters.
  late final PropertiesCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = PropertiesCubit(getIt.get<PropertiesRepoImpl>())
      ..getAllProperties();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FavCubit>.value(
      value: getIt<FavCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.primarySoft,
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              margin: EdgeInsets.all(8.w),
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
          title: Text(
            context.tr(LangKeys.popularHomes),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          centerTitle: true,
        ),
        body: FavoritesLoader(
          child: BlocProvider.value(
            value: _cubit,
            child: BlocBuilder<PropertiesCubit, PropertiesState>(
              builder: (context, state) {
                if (state is PropertiesLoading || state is PropertiesInitial) {
                  return _buildLoading();
                }

                final allItems = context.read<PropertiesCubit>().properties;
                final filteredItems = allItems.where((item) {
                  final double offer = (item.offerPercentage is num)
                      ? (item.offerPercentage as num).toDouble()
                      : double.tryParse(
                              item.offerPercentage?.toString() ?? '',
                            ) ??
                            0.0;
                  return (item.hasOffer == true) && (offer > 0.0);
                }).toList();

                final properties =
                    filteredItems
                        .map((item) => PropertyModel.fromItems(item))
                        .toList()
                      ..sort(
                        (a, b) =>
                            b.offerPercentage.compareTo(a.offerPercentage),
                      );

                if (properties.isEmpty) {
                  return _buildEmpty(context);
                }

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(top: 16.h, bottom: 24.h),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      // Same layout as PropertiesView.
                      childAspectRatio: 0.63,
                      crossAxisSpacing: 14.w,
                      mainAxisSpacing: 14.h,
                    ),
                    itemCount: properties.length,
                    itemBuilder: (context, index) {
                      final property = properties[index];
                      return BlocBuilder<FavCubit, FavState>(
                        builder: (context, favState) {
                          final favCubit = context.read<FavCubit>();
                          final isFav = favCubit.isFavorite(property.id);
                          // Same card used in PropertiesView.
                          return RealEstateCard(
                            property: property.copyWith(isFavorite: isFav),
                            isGrid: true,
                            onTap: () {
                              context.pushNamed(
                                Routes.popularHomeDetails,
                                arguments: {'propertyId': property.id},
                              );
                            },
                            onFavoriteTap: () {
                              favCubit.toggleFavorite(
                                FavModel(
                                  id: property.id,
                                  title: property.title,
                                  status: property.status,
                                  price: property.price,
                                  city: property.city,
                                  address: property.address,
                                  category: property.category,
                                  imageUrls: property.imageUrls,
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
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return GridView.builder(
      padding: EdgeInsets.all(16.w),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14.h,
        crossAxisSpacing: 14.w,
        childAspectRatio: 0.63,
      ),
      itemCount: 6,
      itemBuilder: (context, index) => Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: const BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.local_offer_outlined,
                size: 50.sp,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              context.tr(LangKeys.noPropertiesFound),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              context.tr(LangKeys.noPropertiesDescription),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.textSecondary,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
