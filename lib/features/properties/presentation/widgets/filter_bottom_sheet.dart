import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../view_model/properties_cubit.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key, required this.cubit, this.pageCategory});

  final PropertiesCubit cubit;
  final String? pageCategory;

  static void show(BuildContext context, {String? pageCategory}) {
    final cubit = context.read<PropertiesCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FilterBottomSheet(cubit: cubit, pageCategory: pageCategory),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late final TextEditingController _searchController;
  late final TextEditingController _minPriceController;
  late final TextEditingController _maxPriceController;
  late final TextEditingController _minAreaController;
  late final TextEditingController _maxAreaController;
  String? _selectedCategory;
  String? _selectedCity;

  static const List<String> _categories = [
    'Luxury',
    'HotelRoom',
    'Workspace',
  ];

  @override
  void initState() {
    super.initState();
    final cubit = widget.cubit;
    _searchController = TextEditingController(text: cubit.searchQuery ?? '');
    _selectedCategory = cubit.category;
    _selectedCity = cubit.city;
    _minPriceController = TextEditingController(
      text: cubit.minPrice?.toStringAsFixed(0) ?? '',
    );
    _maxPriceController = TextEditingController(
      text: cubit.maxPrice?.toStringAsFixed(0) ?? '',
    );
    _minAreaController = TextEditingController(
      text: cubit.minArea?.toStringAsFixed(0) ?? '',
    );
    _maxAreaController = TextEditingController(
      text: cubit.maxArea?.toStringAsFixed(0) ?? '',
    );
    _loadCities();
  }

  Future<void> _loadCities() async {
    await widget.cubit.getCities();
    if (!mounted) return;
    setState(() {
      if (_selectedCity != null &&
          !widget.cubit.cities.contains(_selectedCity)) {
        _selectedCity = null;
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    _minAreaController.dispose();
    _maxAreaController.dispose();
    super.dispose();
  }

  bool get _isRealEstatePage {
    final pageCat = widget.pageCategory?.toLowerCase() ?? '';
    final selectedCat = _selectedCategory?.toLowerCase() ?? '';
    return pageCat == 'luxury' || pageCat.contains('real') || selectedCat == 'luxury';
  }

  void _applyFilters() {
    final searchQuery = _searchController.text.trim();
    final minPrice = _isRealEstatePage
        ? null
        : double.tryParse(_minPriceController.text.trim());
    final maxPrice = _isRealEstatePage
        ? null
        : double.tryParse(_maxPriceController.text.trim());
    final minArea = double.tryParse(_minAreaController.text.trim());
    final maxArea = double.tryParse(_maxAreaController.text.trim());

    widget.cubit.applyFilters(
      searchQuery: searchQuery.isEmpty ? null : searchQuery,
      category: widget.pageCategory ?? _selectedCategory,
      city: _selectedCity,
      minPrice: minPrice,
      maxPrice: maxPrice,
      minArea: minArea,
      maxArea: maxArea,
    );

    Navigator.of(context).pop();
  }

  void _clearFilters() {
    widget.cubit.clearFiltersAndReload();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHandle(),
          _buildHeader(),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Search by Name'),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    controller: _searchController,
                    hintText: 'Enter property name',
                    prefixIcon: Icons.search_rounded,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  _buildSectionTitle('Category'),
                  SizedBox(height: 8.h),
                  _buildCategoryDropdown(),
                  SizedBox(height: 20.h),
                  _buildSectionTitle('City'),
                  SizedBox(height: 8.h),
                  _buildCityDropdown(),
                  SizedBox(height: 20.h),
                  if (!_isRealEstatePage) ...[
                    _buildSectionTitle('Price Range'),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _minPriceController,
                            hintText: 'Min',
                            prefixIcon: Icons.attach_money,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: CustomTextField(
                            controller: _maxPriceController,
                            hintText: 'Max',
                            prefixIcon: Icons.attach_money,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                  ],
                  _buildSectionTitle('Area (m²)'),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: _minAreaController,
                          hintText: 'Min',
                          prefixIcon: Icons.square_foot,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomTextField(
                          controller: _maxAreaController,
                          hintText: 'Max',
                          prefixIcon: Icons.square_foot,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
          _buildButtons(),
        ],
      ),
    );
  }

  Widget _buildHandle() {
    return Center(
      child: Container(
        margin: EdgeInsets.only(top: 12.h),
        width: 40.w,
        height: 4.h,
        decoration: BoxDecoration(
          color: AppColors.grey300,
          borderRadius: BorderRadius.circular(2.r),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Filters',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          GestureDetector(
            onTap: _clearFilters,
            child: Text(
              'Clear All',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.error,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        fontFamily: 'Cairo',
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    if (widget.pageCategory != null) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.grey100,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.grey200),
        ),
        child: Row(
          children: [
            Icon(
              Icons.category_outlined,
              color: AppColors.grey400,
              size: 20.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                widget.pageCategory!,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.grey50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          isExpanded: true,
          hint: Text(
            'Select category',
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
          items: _categories.map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(category),
            );
          }).toList(),
          onChanged: (String? value) {
            setState(() {
              _selectedCategory = value;
            });
          },
        ),
      ),
    );
  }

  Widget _buildCityDropdown() {
    final cities = widget.cubit.cities;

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
                value: _selectedCity,
                isExpanded: true,
                hint: Text(
                  'Select city',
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
                    child: Text(city),
                  );
                }).toList(),
                onChanged: (String? value) {
                  setState(() {
                    _selectedCity = value;
                  });
                },
              ),
            ),
    );
  }

  Widget _buildButtons() {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _clearFilters,
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(0, 48.h),
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'Reset',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: ElevatedButton(
                onPressed: _applyFilters,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.textWhite,
                  minimumSize: Size(0, 48.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Apply',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
