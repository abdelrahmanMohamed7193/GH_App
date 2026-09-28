import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/my_bookings/data/models/booking_model.dart';
import 'package:aqarat/features/my_bookings/presentation/view_model/my_bookings_cubit.dart';
import 'package:aqarat/features/my_bookings/presentation/view_model/my_bookings_states.dart';
import 'package:aqarat/features/my_bookings/presentation/views/widgets/booking_card.dart';
import 'package:aqarat/features/my_bookings/presentation/views/widgets/booking_shimmer.dart';
import 'package:aqarat/features/properties/presentation/view_model/properties_cubit.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyBookingsView extends StatefulWidget {
  final bool isEmbeddedInBottomNav;

  const MyBookingsView({super.key, this.isEmbeddedInBottomNav = true});

  @override
  State<MyBookingsView> createState() => _MyBookingsViewState();
}

class _MyBookingsViewState extends State<MyBookingsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = context.read<MyBookingsCubit>();
      if (cubit.bookings.isEmpty) {
        cubit.getMyBookings();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarySoft,
      body: BlocBuilder<MyBookingsCubit, MyBookingsState>(
        builder: (context, state) {
          if (state is MyBookingsInitial) {
            return const SizedBox.shrink();
          }

          if (state is MyBookingsLoading) {
            return _buildLoading();
          }

          if (state is MyBookingsFailure) {
            return _buildFailure(message: state.message);
          }

          if (state is MyBookingsSuccess) {
            final bookings = state.bookings;
            if (bookings.isEmpty) {
              return _buildEmpty();
            }
            return _buildContent(bookings: bookings);
          }

          // Fallback for any other state, show current cubit bookings if available
          final cubit = context.read<MyBookingsCubit>();
          if (cubit.bookings.isNotEmpty) {
            return _buildContent(bookings: cubit.bookings);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, int count) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16.w,
        widget.isEmbeddedInBottomNav ? 16.h : 48.h,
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
          if (!widget.isEmbeddedInBottomNav)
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
          if (!widget.isEmbeddedInBottomNav) SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(LangKeys.myBookings),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  context.tr(
                    LangKeys.bookingsCount,
                    namedArgs: {'count': count.toString()},
                  ),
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
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            itemCount: 5,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) => const BookingShimmer(),
          ),
        ),
      ],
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
                    context.tr(message),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 20.h),
                  ElevatedButton.icon(
                    onPressed: () =>
                        context.read<MyBookingsCubit>().getMyBookings(),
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
                      Icons.calendar_today_outlined,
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
                    onPressed: () =>
                        context.read<MyBookingsCubit>().refreshBookings(),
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

  Widget _buildContent({required List<BookingModel> bookings}) {
    return Column(
      children: [
        _buildTopBar(context, bookings.length),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => context.read<MyBookingsCubit>().refreshBookings(),
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              itemCount: bookings.length,
              separatorBuilder: (_, _) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final booking = bookings[index];
                String? firstImageUrl;
                String? categoryName;
                try {
                  // Attempt to match booking with property for image/category
                  // This will gracefully fail if PropertiesCubit not in tree
                  final propertiesCubit = context.read<PropertiesCubit>();
                  final props = propertiesCubit.properties;
                  final matching =
                      props.where((p) => p.id == booking.propertyId).isNotEmpty
                      ? props.firstWhere((p) => p.id == booking.propertyId)
                      : null;
                  if (matching != null) {
                    if (matching.imageUrls != null &&
                        matching.imageUrls!.isNotEmpty) {
                      firstImageUrl = matching.imageUrls!.first.toString();
                    }
                    categoryName = matching.category;
                  }
                } catch (_) {}
                return BookingCard(
                  booking: booking,
                  propertyImageUrl: firstImageUrl,
                  categoryName: categoryName,
                  onTap: () {
                    final propertyId = booking.propertyId;
                    if (propertyId != null) {
                      context.pushNamed(
                        Routes.popularHomeDetails,
                        arguments: {'propertyId': propertyId},
                      );
                    }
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
