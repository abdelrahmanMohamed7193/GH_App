import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/properties/data/models/properties_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_states.dart';
import 'package:aqarat/features/properties/presentation/widgets/filter_bottom_sheet.dart';
// import 'package:aqarat/features/properties/presentation/widgets/property_card.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/real_estate/presentation/views/widgets/real_estate_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/app_services/remote_services/service_locator.dart';
import '../../../../core/router/app_routes.dart';

class PropertiesView extends StatefulWidget {
  const PropertiesView({super.key, required this.categoryName, required this.value});
  final String categoryName;
  final String value;
  @override
  State<PropertiesView> createState() => _PropertiesViewState();
}

class _PropertiesViewState extends State<PropertiesView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = context.read<PropertiesCubit>();

      cubit.clearFilters();
      cubit.setFilters(
        category: widget.value,
      );

      cubit.getAllProperties(refresh: true);
    });
  }

  // =========================================================
  // Pagination
  // =========================================================

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 300) {
      context.read<PropertiesCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  bool _hasActiveFilters() {
    final cubit = context.read<PropertiesCubit>();
    return cubit.searchQuery != null ||
        cubit.city != null ||
        cubit.minPrice != null ||
        cubit.maxPrice != null ||
        cubit.minArea != null ||
        cubit.maxArea != null;
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FavCubit>.value(
      value: getIt<FavCubit>(),
      child: FavoritesLoader(
        child: Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: BlocBuilder<PropertiesCubit, PropertiesState>(
            builder: (context, state) {
              // ===================================================
              // First Loading
              // ===================================================

              if (state is PropertiesLoading) {
                return _buildLoading(widget.categoryName);
              }

              // ===================================================
              // First Failure
              // ===================================================

              if (state is PropertiesFailure) {
                return _buildFailure(
                  message: state.message,
                  title: widget.categoryName,
                );
              }

              // ===================================================
              // Success
              // ===================================================

              if (state is PropertiesSuccess) {
                return _buildContent(
                  properties: state.properties,
                  hasMore: state.hasMore,
                  title: widget.categoryName,
                );
              }

              // ===================================================
              // Pagination Loading
              // ===================================================

              if (state is PropertiesPaginationLoading) {
                return _buildContent(
                  properties: state.properties,
                  hasMore: true,
                  showPaginationLoader: true,
                );
              }

              // ===================================================
              // Pagination Failure
              // ===================================================

              if (state is PropertiesPaginationFailure) {
                return _buildContent(
                  properties: state.properties,
                  hasMore: true,
                  paginationError: state.message,
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  // =========================================================
  // Content
  // =========================================================

  Widget _buildContent({
    required PropertiesModel properties,
    required bool hasMore,
    bool showPaginationLoader = false,
    String? paginationError,
    String? title,
  }) {
    final items = properties.items ?? [];
    final resolvedTitle = title ?? widget.categoryName;

    // =======================================================
    // Empty
    // =======================================================

    if (items.isEmpty) {
      return Column(
        children: [
          _buildTopBar(
            context,
            properties.totalCount ?? 0,
            resolvedTitle,
          ),
          Expanded(
            child: _buildEmpty(),
          ),
        ],
      );
    }

    // =======================================================
    // Grid
    // =======================================================

    return Column(
      children: [
        _buildTopBar(
          context,
          properties.totalCount ?? items.length,
          resolvedTitle,
        ),

        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount =
              constraints.maxWidth > 900
                  ? 4
                  : constraints.maxWidth > 600
                  ? 3
                  : 2;

              return RefreshIndicator(
                onRefresh: () async {
                  await context
                      .read<PropertiesCubit>()
                      .refreshProperties();
                },
                child: GridView.builder(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: EdgeInsets.only(
                    left: 16.w,
                    right: 16.w,
                    top: 16.h,
                    bottom: 24.h,
                  ),
                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 14.h,
                    crossAxisSpacing: 14.w,
                    childAspectRatio: 0.63,
                  ),

                  // إضافة عنصر للـ loader أو error
                  itemCount: items.length +
                      ((showPaginationLoader || paginationError != null)
                          ? 1
                          : 0),

                  itemBuilder: (context, index) {
                    // =================================================
                    // Pagination Loader / Error
                    // =================================================

                    if (index >= items.length) {
                      if (paginationError != null) {
                        return _buildPaginationError(
                          paginationError,
                        );
                      }

                      return _buildPaginationLoader();
                    }

                    // =================================================
                    // Property
                    // =================================================

                    final property = items[index];

                    return BlocBuilder<FavCubit, FavState>(
                      builder: (context, favState) {
                        final favCubit = context.read<FavCubit>();
                        final isFav = property.id != null
                            ? favCubit.isFavorite(property.id!)
                            : false;

                        return RealEstateCard(
                          property: PropertyModel.fromItems(property)
                              .copyWith(isFavorite: isFav),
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
                            final fav = FavModel(
                              id: property.id,
                              title: property.title,
                              description: property.description,
                              category: property.category,
                              status: property.status,
                              price: property.price,
                              city: property.city,
                              address: property.address,
                              areaInMeters: property.areaInMeters,
                              createdAt: property.createdAt,
                              imageUrls: property.imageUrls
                                  ?.map((e) => e.toString())
                                  .toList(),
                            );
                            favCubit.toggleFavorite(fav);
                          },
                        );

                        // Old PropertyCard usage kept for reference:
                        // return PropertyCard(
                        //   property: property,
                        //   isFavorite: isFav,
                        //   onTap: () {
                        //     context.pushNamed(
                        //       Routes.popularHomeDetails,
                        //       arguments: {
                        //         'propertyId': property.id,
                        //       },
                        //     );
                        //   },
                        //   onFavoriteTap: () {
                        //     final fav = FavModel(
                        //       id: property.id,
                        //       title: property.title,
                        //       description: property.description,
                        //       category: property.category,
                        //       status: property.status,
                        //       price: property.price,
                        //       city: property.city,
                        //       address: property.address,
                        //       areaInMeters: property.areaInMeters,
                        //       createdAt: property.createdAt,
                        //       imageUrls: property.imageUrls
                        //           ?.map((e) => e.toString())
                        //           .toList(),
                        //     );
                        //     favCubit.toggleFavorite(fav);
                        //   },
                        // );
                      },
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // =========================================================
  // Top Bar
  // =========================================================

  Widget _buildTopBar(
      BuildContext context,
      int count,
      String title,
      ) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16.w,
        48.h,
        16.w,
        16.h,
      ),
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
          // ===================================================
          // Back
          // ===================================================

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

          // ===================================================
          // Title
          // ===================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(title),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),

                SizedBox(height: 2.h),

                Text(
                  '$count ${context.tr(title)}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),

          // ===================================================
          // Filter
          // ===================================================

          GestureDetector(
            onTap: () => FilterBottomSheet.show(context, pageCategory: widget.value),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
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
                if (_hasActiveFilters())
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 10.w,
                      height: 10.w,
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.surface, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // Loading
  // =========================================================

  Widget _buildLoading(String title) {
    return Column(
      children: [
        _buildTopBar(context, 0,title),

        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount =
              constraints.maxWidth > 900
                  ? 4
                  : constraints.maxWidth > 600
                  ? 3
                  : 2;

              return GridView.builder(
                padding: EdgeInsets.all(16.w),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 14.h,
                  crossAxisSpacing: 14.w,
                  childAspectRatio: 0.68,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return _buildPropertyShimmer();
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // =========================================================
  // Shimmer Placeholder
  // =========================================================

  Widget _buildPropertyShimmer() {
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
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 12.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius:
                      BorderRadius.circular(6.r),
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Container(
                    height: 10.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius:
                      BorderRadius.circular(6.r),
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Container(
                    height: 10.h,
                    width: 70.w,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius:
                      BorderRadius.circular(6.r),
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

  // =========================================================
  // Empty
  // =========================================================

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: const BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.home_work_outlined,
                size: 50.sp,
                color: AppColors.textSecondary,
              ),
            ),

            SizedBox(height: 20.h),

            Text(
              context.tr(LangKeys.noPropertiesFound),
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
              context.tr(LangKeys.noPropertiesDescription),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.textSecondary,
                fontFamily: 'Cairo',
              ),
            ),

            SizedBox(height: 20.h),

            ElevatedButton.icon(
              onPressed: () {
                context
                    .read<PropertiesCubit>()
                    .refreshProperties();
              },
              icon: const Icon(
                Icons.refresh_rounded,
              ),
              label: Text(
                context.tr(LangKeys.tryAgain),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // First Error
  // =========================================================

  Widget _buildFailure({
    required String message,
    required String title,
  }) {
    return Column(
      children: [
        _buildTopBar(context, 0,title),

        Expanded(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 32.w,
              ),
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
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
                    onPressed: () {
                      context
                          .read<PropertiesCubit>()
                          .getAllProperties(
                        refresh: true,
                      );
                    },
                    icon: const Icon(
                      Icons.refresh_rounded,
                    ),
                    label: Text(
                      context.tr(LangKeys.retry),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // Pagination Loader
  // =========================================================

  Widget _buildPaginationLoader() {
    return Center(
      child: SizedBox(
        width: 28.w,
        height: 28.w,
        child: const CircularProgressIndicator(),
      ),
    );
  }

  // =========================================================
  // Pagination Error
  // =========================================================

  Widget _buildPaginationError(
      String message,
      ) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 20.h,
      ),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 28.sp,
            color: AppColors.error,
          ),

          SizedBox(height: 8.h),

          Text(
            context.tr(LangKeys.failedToLoadMore),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),

          SizedBox(height: 8.h),

          IconButton(
            onPressed: () {
              context
                  .read<PropertiesCubit>()
                  .loadMore();
            },
            icon: const Icon(
              Icons.refresh_rounded,
            ),
          ),
        ],
      ),
    );
  }
}