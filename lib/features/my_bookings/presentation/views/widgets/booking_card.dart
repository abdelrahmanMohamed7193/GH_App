import 'package:aqarat/core/app_services/remote_services/end_points.dart';
import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/helpers.dart';
import 'package:aqarat/features/my_bookings/data/models/booking_model.dart';
import 'package:aqarat/features/properties_details/data/repos/properties_details_repos_impl.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingCard extends StatefulWidget {
  final BookingModel booking;
  final String? propertyImageUrl;
  final String? categoryName;
  final VoidCallback? onTap;

  const BookingCard({
    super.key,
    required this.booking,
    this.propertyImageUrl,
    this.categoryName,
    this.onTap,
  });

  @override
  State<BookingCard> createState() => _BookingCardState();
}

class _BookingCardState extends State<BookingCard> {
  String? _fetchedImageUrl;
  String? _fetchedCategory;
  String? _fetchedLocation;
  String? _fetchedListingType;
  bool _isLoadingDetails = false;

  @override
  void initState() {
    super.initState();
    _fetchedImageUrl = widget.propertyImageUrl;
    _fetchedCategory = widget.categoryName;
    if ((_fetchedImageUrl == null || _fetchedImageUrl!.isEmpty) &&
        widget.booking.propertyId != null) {
      _fetchPropertyDetails();
    }
  }

  Future<void> _fetchPropertyDetails() async {
    if (_isLoadingDetails) return;
    setState(() => _isLoadingDetails = true);
    try {
      final repo = getIt.get<PropertiesDetailsRepoImpl>();
      final result = await repo.getPropertiesDetails(
        propertyId: widget.booking.propertyId!,
      );
      result.fold((failure) {}, (model) {
        if (mounted) {
          setState(() {
            if (model.imageUrls != null && model.imageUrls!.isNotEmpty) {
              final rawImg = model.imageUrls!.first.toString();
              if (rawImg.startsWith('http')) {
                _fetchedImageUrl = rawImg;
              } else if (rawImg.startsWith('/')) {
                _fetchedImageUrl = "${EndPoints.imageStorage}$rawImg";
              } else {
                _fetchedImageUrl = "${EndPoints.imageStorage}/$rawImg";
              }
            }
            _fetchedCategory = model.category;
            // Show only City name as requested
            _fetchedLocation = model.city ?? '';
            _fetchedListingType = model.listingType;
          });
        }
      });
    } catch (_) {}
    if (mounted) setState(() => _isLoadingDetails = false);
  }

  String _formatListingType(BuildContext context, String? type) {
    if (type == null || type.isEmpty) return '';
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final t = type.replaceAll(' ', '').toLowerCase();
    if (t.contains('sale')) {
      return isArabic ? 'للبيع' : 'For Sale';
    } else if (t.contains('rent')) {
      return isArabic ? 'للإيجار' : 'For Rent';
    }
    return type;
  }

  @override
  Widget build(BuildContext context) {
    final statusStyle = _getStatusStyle(widget.booking.status ?? '');
    final listingTypeStr = _formatListingType(context, _fetchedListingType);

    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.surfaceVariant, width: 1.w),
          boxShadow: AppColors.softShadow,
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Property Image Thumbnail with Overlaid Status Badge
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child:
                            _fetchedImageUrl != null &&
                                _fetchedImageUrl!.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: _fetchedImageUrl!,
                                width: 90.w,
                                height: 95.h,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: 90.w,
                                  height: 95.h,
                                  color: AppColors.surfaceVariant,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    _buildPlaceholder(),
                              )
                            : _buildPlaceholder(),
                      ),

                      // Status Badge
                      Positioned(
                        top: 4.h,
                        right: 4.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: statusStyle['soft'],
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            statusStyle['label'],
                            style: TextStyle(
                              fontSize: 9.sp,
                              fontWeight: FontWeight.bold,
                              color: statusStyle['color'],
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 12.w),

                  // 2. Main Content (Category, Title, Location, Listing Type, Price)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category & Listing Type Chips Row
                        Row(
                          children: [
                            if (_fetchedCategory != null &&
                                _fetchedCategory!.isNotEmpty) ...[
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.08,
                                  ),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Text(
                                  _fetchedCategory!,
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                              ),
                              SizedBox(width: 6.w),
                            ],
                            if (listingTypeStr.isNotEmpty)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.secondary.withValues(
                                    alpha: 0.12,
                                  ),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Text(
                                  listingTypeStr,
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.secondaryDark,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 6.h),

                        // Property Title
                        Text(
                          widget.booking.propertyTitle ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontFamily: 'Cairo',
                          ),
                        ),

                        // City Location Row
                        if (_fetchedLocation != null &&
                            _fetchedLocation!.isNotEmpty) ...[
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 13.sp,
                                color: AppColors.textSecondary,
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: Text(
                                  _fetchedLocation!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    color: AppColors.textSecondary,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],

                        SizedBox(height: 6.h),

                        // Total Price Tag
                        if (widget.booking.totalPrice != null)
                          Row(
                            children: [
                              Text(
                                '${widget.booking.totalPrice}',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'EGP',
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 3. Bottom Inspection Dates Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildDateItem(
                    label: context.tr(LangKeys.inspectionDateFrom),
                    date: _parseAndFormatDate(widget.booking.checkInDate),
                    icon: Icons.calendar_today_rounded,
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                  _buildDateItem(
                    label: context.tr(LangKeys.inspectionDateTo),
                    date: _parseAndFormatDate(widget.booking.checkOutDate),
                    icon: Icons.event_available_rounded,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 90.w,
      height: 95.h,
      color: AppColors.primary.withValues(alpha: 0.08),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home_work_outlined, size: 28.sp, color: AppColors.primary),
          SizedBox(height: 2.h),
          Text(
            'ID: #${widget.booking.propertyId ?? ''}',
            style: TextStyle(
              fontSize: 9.sp,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateItem({
    required String label,
    required String date,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(icon, size: 14.sp, color: AppColors.primary),
        SizedBox(width: 6.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                color: AppColors.textSecondary,
                fontFamily: 'Cairo',
              ),
            ),
            Text(
              date,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Map<String, dynamic> _getStatusStyle(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return {
          'label': 'status_confirmed'.tr(),
          'color': AppColors.success,
          'soft': AppColors.successSoft,
        };
      case 'pending':
        return {
          'label': 'status_pending'.tr(),
          'soft': AppColors.warningSoft,
          'color': AppColors.warning,
        };
      case 'completed':
        return {
          'label': 'status_completed'.tr(),
          'color': AppColors.info,
          'soft': AppColors.infoSoft,
        };
      case 'cancelled':
      case 'canceled':
        return {
          'label': 'status_cancelled'.tr(),
          'color': AppColors.error,
          'soft': AppColors.errorSoft,
        };
      default:
        return {
          'label': status.isNotEmpty ? status : 'status_unknown'.tr(),
          'color': AppColors.textSecondary,
          'soft': AppColors.surfaceVariant,
        };
    }
  }

  String _parseAndFormatDate(String? rawDate) {
    if (rawDate == null || rawDate.isEmpty) return '-';
    try {
      final dateTime = DateTime.parse(rawDate);
      return Helpers.formatDate(dateTime);
    } catch (_) {
      return rawDate;
    }
  }
}
