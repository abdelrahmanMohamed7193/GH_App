import 'dart:io';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/validators.dart';
import 'package:aqarat/core/widgets/custom_text_field.dart';
import 'package:aqarat/features/list_property/presentation/view_model/list_property_cubit.dart';
import 'package:aqarat/features/list_property/presentation/view_model/list_property_states.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListPropertyForm extends StatefulWidget {
  const ListPropertyForm({super.key});

  @override
  State<ListPropertyForm> createState() => _ListPropertyFormState();
}

class _ListPropertyFormState extends State<ListPropertyForm> {
  late final ListPropertyCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<ListPropertyCubit>();
    _cubit.phoneController.addListener(_onPhoneChanged);
  }

  void _onPhoneChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _cubit.phoneController.removeListener(_onPhoneChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ListPropertyCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Property Title
        CustomTextField(
          controller: cubit.titleController,
          labelText: context.tr(LangKeys.propertyTitleLabel),
          hintText: context.tr(LangKeys.propertyTitleHint),
          prefixIcon: Icons.title_rounded,
          textInputAction: TextInputAction.next,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(LangKeys.propertyTitleRequired);
            }
            return null;
          },
        ),
        SizedBox(height: 14.h),

        // 2. City Dropdown
        Text(
          context.tr(LangKeys.cityLabel),
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 8.h),
        BlocBuilder<ListPropertyCubit, ListPropertyState>(
          builder: (context, state) {
            return _buildCityDropdown(context, cubit);
          },
        ),
        SizedBox(height: 14.h),

        // 3. Phone Number
        CustomTextField(
          controller: cubit.phoneController,
          labelText: context.tr(LangKeys.phone),
          hintText: context.tr(LangKeys.phoneHint),
          prefixIcon: Icons.phone_outlined,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          validator: AppValidators.phone,
        ),
        if (AppValidators.detectPhoneCountry(cubit.phoneController.text)['isValid'] == true) ...[
          SizedBox(height: 4.h),
          Row(
            children: [
              Icon(Icons.check_circle, size: 14.sp, color: AppColors.success),
              SizedBox(width: 6.w),
              Text(
                '${AppValidators.detectPhoneCountry(cubit.phoneController.text)['message']} (${AppValidators.detectPhoneCountry(cubit.phoneController.text)['country']}) ✓',
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.success,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
        SizedBox(height: 14.h),

        // 4. Description (الوصف / الملاحظات)
        CustomTextField(
          controller: cubit.descriptionController,
          labelText: context.tr(LangKeys.descriptionLabel),
          hintText: context.tr(LangKeys.descriptionHint),
          prefixIcon: Icons.description_outlined,
          maxLines: 3,
          keyboardType: TextInputType.multiline,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(LangKeys.descriptionRequired);
            }
            return null;
          },
        ),
        SizedBox(height: 14.h),

        // 5. Listing Type Choice (بيع / إيجار)
        Text(
          context.tr(LangKeys.listingTypeLabel),
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: ChoiceChip(
                label: Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Text(
                    context.tr(LangKeys.forSale),
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 13.sp,
                      color: cubit.selectedListingType == 'ForSale'
                          ? Colors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                selected: cubit.selectedListingType == 'ForSale',
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.grey50,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      cubit.selectedListingType = 'ForSale';
                    });
                  }
                },
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: ChoiceChip(
                label: Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Text(
                    context.tr(LangKeys.forRent),
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 13.sp,
                      color: cubit.selectedListingType == 'ForRent'
                          ? Colors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                selected: cubit.selectedListingType == 'ForRent',
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.grey50,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      cubit.selectedListingType = 'ForRent';
                    });
                  }
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 14.h),

        // 6. Price
        CustomTextField(
          controller: cubit.priceController,
          labelText: context.tr(LangKeys.priceLabel),
          hintText: context.tr(LangKeys.priceHint),
          prefixIcon: Icons.payments_outlined,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(LangKeys.priceRequired);
            }
            return null;
          },
        ),
        SizedBox(height: 14.h),

        // 7. Area
        CustomTextField(
          controller: cubit.areaController,
          labelText: context.tr(LangKeys.areaLabel),
          hintText: context.tr(LangKeys.areaHint),
          prefixIcon: Icons.square_foot_rounded,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(LangKeys.areaRequired);
            }
            return null;
          },
        ),
        SizedBox(height: 14.h),

        // 8. Address
        CustomTextField(
          controller: cubit.addressController,
          labelText: context.tr(LangKeys.addressLabel),
          hintText: context.tr(LangKeys.addressHint),
          prefixIcon: Icons.location_on_outlined,
          textInputAction: TextInputAction.done,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(LangKeys.addressRequired);
            }
            return null;
          },
        ),
        SizedBox(height: 16.h),

        // 9. Property Images Section (1 to 3 images)
        Text(
          'صور العقار (بحد أقصى 3 صور)',
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 8.h),
        BlocBuilder<ListPropertyCubit, ListPropertyState>(
          builder: (context, state) {
            return Row(
              children: [
                if (cubit.selectedImages.length < 3)
                  GestureDetector(
                    onTap: () => cubit.pickImages(),
                    child: Container(
                      width: 80.w,
                      height: 80.w,
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_a_photo_rounded,
                            color: AppColors.primary,
                            size: 24.sp,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'إضافة صورة',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: AppColors.primary,
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (cubit.selectedImages.isNotEmpty) ...[
                  SizedBox(width: 10.w),
                  Expanded(
                    child: SizedBox(
                      height: 80.w,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: cubit.selectedImages.length,
                        separatorBuilder: (_, __) => SizedBox(width: 8.w),
                        itemBuilder: (context, index) {
                          final img = cubit.selectedImages[index];
                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.file(
                                  File(img.path),
                                  width: 80.w,
                                  height: 80.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                top: 4.w,
                                right: 4.w,
                                child: GestureDetector(
                                  onTap: () => cubit.removeImage(index),
                                  child: Container(
                                    padding: EdgeInsets.all(4.w),
                                    decoration: const BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.close,
                                      size: 14.sp,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildCityDropdown(BuildContext context, ListPropertyCubit cubit) {
    final cities = cubit.cities;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.grey50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200),
      ),
      child: cities.isEmpty
          ? Padding(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              child: Row(
                children: [
                  SizedBox(
                    width: 18.w,
                    height: 18.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Loading cities...',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 14.sp,
                      color: AppColors.textHint,
                    ),
                  ),
                ],
              ),
            )
          : DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: cubit.selectedCity,
                isExpanded: true,
                hint: Text(
                  context.tr(LangKeys.cityHint),
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14.sp,
                    color: AppColors.textHint,
                  ),
                ),
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.grey400,
                  size: 22.sp,
                ),
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                ),
                items: cities.map((String city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(city, style: const TextStyle(fontFamily: 'Cairo')),
                  );
                }).toList(),
                onChanged: (String? value) {
                  cubit.selectCity(value);
                },
              ),
            ),
    );
  }
}
