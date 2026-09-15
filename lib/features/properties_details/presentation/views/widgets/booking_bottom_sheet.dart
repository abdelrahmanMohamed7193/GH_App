import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../view_model/properties_details_cubit.dart';

class BookingBottomSheet extends StatefulWidget {
  const BookingBottomSheet({
    super.key,
    required this.propertyId,
    required this.cubit,
  });

  final int propertyId;
  final PropertiesDetailCubit cubit;

  static void show(BuildContext context, {required int propertyId}) {
    final cubit = context.read<PropertiesDetailCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Padding(
        // Lifts the sheet above the keyboard and lets the inner
        // SingleChildScrollView shrink/scroll so every field stays reachable.
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
        ),
        child: BookingBottomSheet(propertyId: propertyId, cubit: cubit),
      ),
    );
  }

  @override
  State<BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<BookingBottomSheet> {
  late final TextEditingController _notesController;
  late final TextEditingController _phoneController;
  late final ScrollController _scrollController;
  late final FocusNode _phoneFocusNode;
  late final FocusNode _notesFocusNode;
  DateTime? _checkInDate;
  DateTime? _checkOutDate;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController();
    _phoneController = TextEditingController();
    _scrollController = ScrollController();
    _phoneFocusNode = FocusNode()..addListener(_scrollToFocusedField);
    _notesFocusNode = FocusNode()..addListener(_scrollToFocusedField);
  }

  /// When the keyboard opens for a field, scroll the sheet so the
  /// focused field stays visible above the keyboard.
  void _scrollToFocusedField() {
    if (!_phoneFocusNode.hasFocus && !_notesFocusNode.hasFocus) return;
    Future.delayed(const Duration(milliseconds: 350), () {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _notesController.dispose();
    _phoneController.dispose();
    _scrollController.dispose();
    _phoneFocusNode.dispose();
    _notesFocusNode.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isCheckIn}) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: isCheckIn ? (_checkInDate ?? now) : (_checkOutDate ?? now),
      firstDate: isCheckIn ? now : (_checkInDate ?? now),
      lastDate: now.add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.textWhite,
              surface: AppColors.surface,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isCheckIn) {
          _checkInDate = picked;
          if (_checkOutDate != null && _checkOutDate!.isBefore(picked)) {
            _checkOutDate = null;
          }
        } else {
          _checkOutDate = picked;
        }
      });
    }
  }

  void _submit() {
    if (_checkInDate == null || _checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select check-in and check-out dates',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 13.sp),
          ),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please enter your phone number',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 13.sp),
          ),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final formatter = DateFormat('yyyy-MM-dd');

    setState(() => _isLoading = true);

    widget.cubit.bookingProperty(
      propertyId: widget.propertyId,
      checkInDate: formatter.format(_checkInDate!),
      checkOutDate: formatter.format(_checkOutDate!),
      notes: _notesController.text.trim(),
      contactPhone: _phoneController.text.trim(),
    );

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
              controller: _scrollController,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Check-in Date'),
                  SizedBox(height: 8.h),
                  _buildDateField(
                    label: 'Select check-in date',
                    date: _checkInDate,
                    onTap: () => _pickDate(isCheckIn: true),
                  ),
                  SizedBox(height: 20.h),
                  _buildSectionTitle('Check-out Date'),
                  SizedBox(height: 8.h),
                  _buildDateField(
                    label: 'Select check-out date',
                    date: _checkOutDate,
                    onTap: () => _pickDate(isCheckIn: false),
                  ),
                  SizedBox(height: 20.h),
                  _buildSectionTitle('Phone Number'),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    controller: _phoneController,
                    focusNode: _phoneFocusNode,
                    hintText: 'Enter your phone number',
                    prefixIcon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  _buildSectionTitle('Notes'),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    controller: _notesController,
                    focusNode: _notesFocusNode,
                    hintText: 'Any special requests...',
                    prefixIcon: Icons.note_outlined,
                    maxLines: 3,
                    textInputAction: TextInputAction.done,
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
          _buildSubmitButton(),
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
              'Book Property',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Icon(
              Icons.close_rounded,
              size: 24.sp,
              color: AppColors.textSecondary,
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

  Widget _buildDateField({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    final formattedDate = date != null ? DateFormat('MMM dd, yyyy').format(date) : null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.grey50,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.grey200),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today_outlined, size: 20.sp, color: AppColors.grey400),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                formattedDate ?? label,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  color: date != null ? AppColors.textPrimary : AppColors.textHint,
                ),
              ),
            ),
            if (date != null)
              GestureDetector(
                onTap: () => setState(() {
                  if (label == 'Select check-in date') {
                    _checkInDate = null;
                  } else {
                    _checkOutDate = null;
                  }
                }),
                child: Icon(Icons.close_rounded, size: 18.sp, color: AppColors.grey400),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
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
        child: ElevatedButton(
          onPressed: _isLoading ? null : _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.textWhite,
            minimumSize: Size(double.infinity, 52.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            elevation: 0,
          ),
          child: _isLoading
              ? SizedBox(
                  height: 22.h,
                  width: 22.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.textWhite),
                  ),
                )
              : Text(
                  'Confirm Booking',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
        ),
      ),
    );
  }
}
