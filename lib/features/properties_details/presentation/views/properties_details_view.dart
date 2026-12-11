import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/my_bookings/data/repos/my_bookings_repo_impl.dart';
import 'package:aqarat/features/my_bookings/presentation/view_model/my_bookings_cubit.dart';
import 'package:aqarat/features/properties_details/presentation/view_model/properties_details_cubit.dart';
import 'package:aqarat/features/properties_details/presentation/view_model/properties_details_states.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/booking_bottom_sheet.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/details_bottom_bar.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/details_description_section.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/details_features_section.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/details_image_header.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/details_location_card.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/details_specs_card.dart';
import 'package:aqarat/features/properties_details/presentation/views/widgets/details_title_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/app_services/remote_services/service_locator.dart';
import '../../data/repos/properties_details_repos_impl.dart';

class PropertiesDetailsView extends StatelessWidget {
  const PropertiesDetailsView({super.key, required this.propertyId});

  final int propertyId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PropertiesDetailCubit(
        getIt.get<PropertiesDetailsRepoImpl>(),
        getIt.get<MyBookingsRepoImpl>(),
        getIt.get<MyBookingsCubit>(),
      )..getPropertiesDetails(propertyId: propertyId),
      child: BlocBuilder<PropertiesDetailCubit, PropertiesDetailsState>(
        builder: (context, state) {
          // =====================================================
          // Loading
          // =====================================================

          if (state is PropertiesDetailsLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // =====================================================
          // Error
          // =====================================================

          if (state is PropertiesDetailsError) {
            return Scaffold(
              backgroundColor: AppColors.scaffoldBackground,
              body: Center(
                child: Padding(
                  padding: EdgeInsets.all(24.w),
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
                        state.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textPrimary,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      SizedBox(height: 20.h),
                      ElevatedButton.icon(
                        onPressed: () {
                          context
                              .read<PropertiesDetailCubit>()
                              .getPropertiesDetails(propertyId: propertyId);
                        },
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          // =====================================================
          // Get Property
          // =====================================================

          final cubit = context.read<PropertiesDetailCubit>();

          final property = cubit.propertiesDetailsModel;

          // =====================================================
          // No Data
          // =====================================================

          if (property == null) {
            return Scaffold(
              backgroundColor: AppColors.scaffoldBackground,
              body: Center(
                child: Text(
                  'Property not found',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            );
          }

          // =====================================================
          // Success
          // =====================================================

          return BlocProvider<FavCubit>.value(
            value: getIt<FavCubit>(),
            child: FavoritesLoader(
              child:
                  BlocListener<PropertiesDetailCubit, PropertiesDetailsState>(
                    listenWhen: (prev, curr) =>
                        curr is BookingPropertyLoading ||
                        curr is BookingPropertySuccessState ||
                        curr is BookingPropertyError ||
                        curr is CancelBookingLoading ||
                        curr is CancelBookingSuccess ||
                        curr is CancelBookingError,
                    listener: (context, state) {
                      if (state is BookingPropertyLoading ||
                          state is CancelBookingLoading) {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) =>
                              const Center(child: CircularProgressIndicator()),
                        );
                      } else if (state is BookingPropertySuccessState) {
                        Navigator.of(context).pop();
                        context
                            .read<PropertiesDetailCubit>()
                            .getPropertiesDetails(propertyId: propertyId);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Booking confirmed successfully!',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13.sp,
                              ),
                            ),
                            backgroundColor: AppColors.success,
                          ),
                        );
                      } else if (state is CancelBookingSuccess) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              state.message,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13.sp,
                              ),
                            ),
                            backgroundColor: AppColors.success,
                          ),
                        );
                        context
                            .read<PropertiesDetailCubit>()
                            .getPropertiesDetails(propertyId: propertyId);
                      } else if (state is BookingPropertyError) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              state.message,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13.sp,
                              ),
                            ),
                            backgroundColor: AppColors.error,
                          ),
                        );
                      } else if (state is CancelBookingError) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              state.message,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13.sp,
                              ),
                            ),
                            backgroundColor: AppColors.error,
                          ),
                        );
                      }
                    },
                    child: Scaffold(
                      backgroundColor: AppColors.scaffoldBackground,

                      body: CustomScrollView(
                        physics: const BouncingScrollPhysics(),
                        slivers: [
                          BlocBuilder<FavCubit, FavState>(
                            builder: (context, favState) {
                              final favCubit = context.read<FavCubit>();
                              final propertyId = property.id;
                              final isFav = propertyId != null
                                  ? favCubit.isFavorite(propertyId)
                                  : false;

                              return DetailsImageHeader(
                                property: property,
                                onBackTap: () => context.pop(),
                                isFavorite: isFav,
                                onFavoriteTap: () {
                                  favCubit.toggleFavorite(
                                    FavModel(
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
                                      imageUrls: property.imageUrls,
                                    ),
                                  );
                                },
                              );
                            },
                          ),

                          SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 16.h),
                                DetailsTitleSection(property: property),
                                SizedBox(height: 16.h),
                                DetailsSpecsCard(property: property),
                                SizedBox(height: 24.h),
                                DetailsDescriptionSection(property: property),
                                SizedBox(height: 24.h),
                                DetailsFeaturesSection(property: property),
                                DetailsLocationCard(property: property),
                                SizedBox(height: 120.h),
                              ],
                            ),
                          ),
                        ],
                      ),

                      // =====================================================
                      // Bottom Bar
                      // =====================================================
                      bottomSheet: DetailsBottomBar(
                        isBooked: property.hasActiveUserBooking,
                        onWhatsAppTap: () async {
                          final Uri uri = Uri.parse(
                            'https://wa.me/201097639878',
                          );
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );
                          }
                        },
                        onBookTap: () => BookingBottomSheet.show(
                          context,
                          propertyId: property.id!,
                        ),
                        onCancelTap: () {
                          _showCancelDialog(context, property.id!);
                        },
                      ),
                    ),
                  ),
            ),
          );
        },
      ),
    );
  }

  void _showCancelDialog(BuildContext context, int propertyId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Text(
          'Cancel Booking',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to cancel this booking?',
          style: TextStyle(fontFamily: 'Cairo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'No',
              style: TextStyle(
                fontFamily: 'Cairo',
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<PropertiesDetailCubit>().cancelBooking(
                propertyId: propertyId,
              );
            },
            child: Text(
              'Yes, Cancel',
              style: TextStyle(
                fontFamily: 'Cairo',
                color: AppColors.error,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
