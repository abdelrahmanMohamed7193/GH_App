import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_text_field.dart';
import 'package:aqarat/features/list_property/presentation/view_model/list_property_cubit.dart';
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

        // 2. City
        CustomTextField(
          controller: cubit.cityController,
          labelText: context.tr(LangKeys.cityLabel),
          hintText: context.tr(LangKeys.cityHint),
          prefixIcon: Icons.location_city_rounded,
          textInputAction: TextInputAction.next,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(LangKeys.cityRequired);
            }
            return null;
          },
        ),
        SizedBox(height: 14.h),

        // 3. Description (الوصف / الملاحظات)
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

        // 4. Listing Type Choice (بيع / إيجار)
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

        // 5. Price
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

        // 6. Area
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

        // 7. Address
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
      ],
    );
  }
}
