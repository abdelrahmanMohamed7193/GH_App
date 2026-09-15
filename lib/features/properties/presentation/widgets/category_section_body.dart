import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/field_visibility.dart';
import 'package:aqarat/features/properties/data/models/properties_model.dart';
import 'package:aqarat/features/properties/data/repos/properties_repos_impl.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_cubit.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_states.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Shared API-driven grid body used by the four main sections
/// (RealEstate / StudentHousing / Workspaces / HotelRooms).
///
/// It fetches its own [category] through the same properties API and the
/// same [PropertiesModel], owns an isolated [PropertiesCubit] instance, and
/// renders loading / failure / empty / content states around the section's
/// own app bar and card builder — so no state-handling code is duplicated
/// across the four views.
class CategorySectionBody extends StatefulWidget {
  /// API category value (e.g. "Luxury", "HotelRoom", ...).
  final String category;

  /// When true, only items with an active offer are displayed.
  final bool showOffersOnly;

  /// Grid card aspect ratio, kept per-section to preserve each design.
  final double childAspectRatio;

  /// Builds the section app bar with the live items [count].
  final Widget Function(BuildContext context, int count) appBarBuilder;

  /// Builds the card for a single API [Items] entry.
  final Widget Function(BuildContext context, Items item) cardBuilder;

  const CategorySectionBody({
    super.key,
    required this.category,
    required this.appBarBuilder,
    required this.cardBuilder,
    this.showOffersOnly = false,
    this.childAspectRatio = 0.68,
  });

  @override
  State<CategorySectionBody> createState() => _CategorySectionBodyState();
}

class _CategorySectionBodyState extends State<CategorySectionBody> {
  late final PropertiesCubit _cubit;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _cubit = PropertiesCubit(getIt.get<PropertiesRepoImpl>());
    _cubit.clearFilters();
    _cubit.setFilters(category: widget.category);
    _cubit.getAllProperties(refresh: true);
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      _cubit.loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _cubit.close();
    super.dispose();
  }

  List<Items> _visibleItems(PropertiesModel model) {
    final items = model.items ?? [];
    if (!widget.showOffersOnly) return items;
    return items
        .where(
          (e) => (e.hasOffer ?? false) && hasAmount(e.offerPercentage),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<PropertiesCubit, PropertiesState>(
        builder: (context, state) {
          if (state is PropertiesLoading) {
            return Column(
              children: [
                widget.appBarBuilder(context, 0),
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          if (state is PropertiesFailure) {
            return Column(
              children: [
                widget.appBarBuilder(context, 0),
                Expanded(child: _buildError(state.message)),
              ],
            );
          }

          final PropertiesModel? model = state is PropertiesSuccess
              ? state.properties
              : state is PropertiesPaginationLoading
                  ? state.properties
                  : state is PropertiesPaginationFailure
                      ? state.properties
                      : null;

          if (model == null) {
            return Column(
              children: [
                widget.appBarBuilder(context, 0),
                const Expanded(child: SizedBox.shrink()),
              ],
            );
          }

          final items = _visibleItems(model);
          final count = widget.showOffersOnly
              ? items.length
              : (model.totalCount ?? items.length);

          if (items.isEmpty) {
            return Column(
              children: [
                widget.appBarBuilder(context, count),
                Expanded(child: _buildEmpty()),
              ],
            );
          }

          final showPaginationLoader = state is PropertiesPaginationLoading;
          final paginationError =
              state is PropertiesPaginationFailure ? state.message : null;

          return Column(
            children: [
              widget.appBarBuilder(context, count),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount =
                        constraints.maxWidth > 600 ? 3 : 2;
                    return RefreshIndicator(
                      onRefresh: () => _cubit.refreshProperties(),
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
                          childAspectRatio: widget.childAspectRatio,
                        ),
                        itemCount: items.length +
                            ((showPaginationLoader || paginationError != null)
                                ? 1
                                : 0),
                        itemBuilder: (context, index) {
                          if (index >= items.length) {
                            if (paginationError != null) {
                              return _buildPaginationError(paginationError);
                            }
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return widget.cardBuilder(context, items[index]);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmpty() {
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
          ],
        ),
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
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
              onPressed: () => _cubit.getAllProperties(refresh: true),
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.tr(LangKeys.retry)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaginationError(String message) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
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
            onPressed: () => _cubit.loadMore(),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
    );
  }
}
