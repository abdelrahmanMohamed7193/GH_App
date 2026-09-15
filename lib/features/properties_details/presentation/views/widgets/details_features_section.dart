import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/field_visibility.dart';
import 'package:aqarat/features/properties_details/data/models/properties_details_model.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class _Feature {
  final IconData icon;
  final String label;
  final Color iconColor;

  const _Feature(this.icon, this.label, {this.iconColor = AppColors.primary});
}

/// Unit features section, built from [PropertiesDetailsModel] values.
///
/// Collects the [PropertiesDetailsModel.amenities] entries plus the
/// meaningful per-type fields (bedrooms, bathrooms, area, room type, ...).
/// Any field that is `null`, zero or blank is skipped, and the whole
/// section (including its spacing) disappears when there is nothing
/// meaningful to show.
class DetailsFeaturesSection extends StatelessWidget {
  final PropertiesDetailsModel property;

  const DetailsFeaturesSection({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final features = _collectFeatures(context);
    if (features.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr(LangKeys.features),
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: features.map(_buildChip).toList(),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildChip(_Feature feature) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(feature.icon, size: 16.sp, color: feature.iconColor),
          SizedBox(width: 6.w),
          Flexible(
            child: Text(
              feature.label,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<_Feature> _collectFeatures(BuildContext context) {
    final features = <_Feature>[];

    // Amenities entries first.
    for (final amenity in _parseAmenities(property.amenities)) {
      features.add(
        _Feature(
          Icons.check_circle_outline,
          amenity,
          iconColor: AppColors.success,
        ),
      );
    }

    void addRaw(dynamic value, IconData icon) {
      final text = cleanText(value);
      if (text != null) features.add(_Feature(icon, text));
    }

    final beds = cleanText(property.bedroomsCount);
    if (beds != null) {
      features.add(
        _Feature(Icons.bed_outlined, '$beds ${context.tr(LangKeys.bed)}'),
      );
    }

    final baths = cleanText(property.bathroomsCount);
    if (baths != null) {
      features.add(
        _Feature(
          Icons.bathtub_outlined,
          '$baths ${context.tr(LangKeys.bath)}',
        ),
      );
    }

    final area = cleanText(property.areaInMeters);
    if (area != null) {
      features.add(
        _Feature(
          Icons.square_foot_rounded,
          '$area ${context.tr(LangKeys.sqm)}',
        ),
      );
    }

    addRaw(property.roomType, Icons.meeting_room_outlined);
    addRaw(property.hotelRoomType, Icons.hotel_outlined);
    addRaw(property.workspaceCategory, Icons.business_center_outlined);
    addRaw(property.genderType, Icons.people_outline);
    addRaw(property.pricingType, Icons.payments_outlined);
    addRaw(property.academicTermDuration, Icons.calendar_month_outlined);
    addRaw(property.nearestUniversity, Icons.school_outlined);

    final nights = cleanText(property.nightsMinStay);
    if (nights != null) {
      features.add(
        _Feature(
          Icons.nights_stay_outlined,
          '$nights ${context.tr(LangKeys.nights)}',
        ),
      );
    }

    final seats = cleanText(property.seatsCapacity);
    if (seats != null) {
      features.add(
        _Feature(
          Icons.event_seat_outlined,
          '$seats ${context.tr(LangKeys.seats)}',
        ),
      );
    }

    final capacity = cleanText(property.capacity);
    if (capacity != null) {
      features.add(
        _Feature(
          Icons.groups_outlined,
          '$capacity ${context.tr(LangKeys.capacityLabel)}',
        ),
      );
    }

    return features;
  }

  /// Normalizes the dynamic `amenities` API field (List, single String or
  /// Map) into displayable labels, dropping blank/meaningless entries.
  List<String> _parseAmenities(dynamic amenities) {
    if (amenities == null) return [];
    if (amenities is String) return _splitAmenityText(amenities);
    if (amenities is List) {
      final out = <String>[];
      for (final entry in amenities) {
        if (entry == null) continue;
        if (entry is String) {
          out.addAll(_splitAmenityText(entry));
        } else if (entry is num) {
          if (entry != 0) out.add(entry.toString());
        } else if (entry is Map) {
          final name = entry['name'] ?? entry['title'];
          final text = cleanText(name);
          if (text != null) out.add(text);
        }
      }
      return out;
    }
    if (amenities is Map) {
      final out = <String>[];
      for (final entry in amenities.entries) {
        final key = entry.key.toString().trim();
        if (key.isEmpty) continue;
        final value = entry.value;
        if (value == true) {
          out.add(key);
        } else {
          final text = cleanText(value);
          if (text != null) out.add('$key: $text');
        }
      }
      return out;
    }
    return [];
  }

  List<String> _splitAmenityText(String text) {
    return text
        .split(RegExp(r'[,،;]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }
}
