import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/fav_toast_listener.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/real_estate_card.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavView extends StatefulWidget {
  const FavView({super.key});

  @override
  State<FavView> createState() => _FavViewState();
}

class _FavViewState extends State<FavView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = context.read<FavCubit>();
      if (cubit.favorites.isEmpty) {
        cubit.getAllFavProperties();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FavToastListener(
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        body: BlocBuilder<FavCubit, FavState>(
          builder: (context, state) {
            if (state is FavInitial) {
              return const SizedBox.shrink();
            }

            if (state is FavError) {
              return _buildFailure(message: state.message);
            }

            final cubit = context.read<FavCubit>();
            final favorites = cubit.favorites;

            if (state is FavLoading) {
              if (favorites.isNotEmpty) {
                return _buildContent(favorites: favorites, state: state);
              }
              return _buildLoading();
            }

            if (favorites.isEmpty) {
              return _buildEmpty();
            }
            return _buildContent(favorites: favorites, state: state);
          },
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, int count) {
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
                  context.tr(LangKeys.favorites),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  context.tr(LangKeys.favoritesCount,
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
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return Column(
      children: [
        _buildTopBar(context, 0),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 900
                  ? 4
                  : constraints.maxWidth > 600
                      ? 3
                      : 2;
              return GridView.builder(
                padding: EdgeInsets.all(16.w),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 14.h,
                  crossAxisSpacing: 14.w,
                  childAspectRatio: 0.68,
                ),
                itemCount: 6,
                itemBuilder: (context, index) => _buildShimmer(),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildShimmer() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 6,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(16.r),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 12.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                  Container(
                    height: 10.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                  Container(
                    height: 10.h,
                    width: 70.w,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFailure({required String message}) {
    return Column(
      children: [
        _buildTopBar(context, 0),
        Expanded(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 60.sp,
                    color: AppColors.error,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    context.tr(LangKeys.somethingWentWrong),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 20.h),
                  ElevatedButton.icon(
                    onPressed: () => context.read<FavCubit>().getAllFavProperties(),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(context.tr(LangKeys.retry)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmpty() {
    return Column(
      children: [
        _buildTopBar(context, 0),
        Expanded(
          child: Center(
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
                      Icons.favorite_border_rounded,
                      size: 50.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    context.tr(LangKeys.noFavoritesFound),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    context.tr(LangKeys.noFavoritesDescription),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 20.h),
                  ElevatedButton.icon(
                    onPressed: () => context.read<FavCubit>().refreshFavorites(),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(context.tr(LangKeys.tryAgain)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  PropertyModel _mapFavToProperty(FavModel fav) {
    double toDouble(dynamic value) {
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    final double offer = toDouble(fav.offerPercentage);
    final String firstImage = (fav.imageUrls?.isNotEmpty ?? false)
        ? fav.imageUrls!.first.toString()
        : '';

    String buildLocation(String? c, String? a) {
      final cityStr = c ?? '';
      final addrStr = a ?? '';
      if (cityStr.isNotEmpty && addrStr.isNotEmpty) return '$cityStr, $addrStr';
      if (cityStr.isNotEmpty) return cityStr;
      return addrStr;
    }

    return PropertyModel(
      id: fav.id ?? 0,
      title: fav.title ?? '',
      price: fav.price?.toString() ?? '',
      location: buildLocation(fav.city, fav.address),
      city: fav.city ?? '',
      address: fav.address ?? '',
      beds: 0,
      baths: 0,
      area: toDouble(fav.areaInMeters),
      status: fav.status ?? '',
      imagePath: firstImage,
      imageUrls: fav.imageUrls ?? [],
      isFavorite: true,
      hasOffer: (fav.hasOffer ?? false) && (offer > 0.0),
      offerPercentage: offer,
      category: fav.category ?? '',
      listingType: fav.listingType ?? '',
      phoneNumber1: fav.phoneNumber1 ?? '',
      phoneNumber2: fav.phoneNumber2 ?? '',
      googleMapsLink: fav.googleMapsLink ?? '',
    );
  }

  Widget _buildContent({
    required List<FavModel> favorites,
    required FavState state,
  }) {
    return Column(
      children: [
        _buildTopBar(context, favorites.length),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => context.read<FavCubit>().refreshFavorites(),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 900
                    ? 4
                    : constraints.maxWidth > 600
                        ? 3
                        : 2;
                return GridView.builder(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 14.h,
                    crossAxisSpacing: 14.w,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final fav = favorites[index];
                    final propertyModel = _mapFavToProperty(fav);

                    return RealEstateCard(
                      property: propertyModel,
                      isGrid: true,
                      onTap: () {
                        if (fav.id == null) return;
                        context.pushNamed(
                          Routes.popularHomeDetails,
                          arguments: {'propertyId': fav.id},
                        );
                      },
                      onFavoriteTap: () {
                        context.read<FavCubit>().toggleFavorite(fav);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
