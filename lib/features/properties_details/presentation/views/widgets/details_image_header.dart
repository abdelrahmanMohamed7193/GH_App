import 'package:aqarat/core/app_services/remote_services/end_points.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../data/models/properties_details_model.dart';

class DetailsImageHeader extends StatefulWidget {
  final PropertiesDetailsModel property;
  final VoidCallback onBackTap;
  final VoidCallback onFavoriteTap;
  final bool isFavorite;

  const DetailsImageHeader({
    super.key,
    required this.property,
    required this.onBackTap,
    required this.onFavoriteTap,
    this.isFavorite = false,
  });

  @override
  State<DetailsImageHeader> createState() => _DetailsImageHeaderState();
}

class _DetailsImageHeaderState extends State<DetailsImageHeader> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.property.imageUrls ?? [];
    final bool hasOffer =
        (widget.property.hasOffer == true) &&
        ((widget.property.offerPercentage ?? 0) > 0);

    return SliverAppBar(
      expandedHeight: 360.h,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.primaryDark,
      leading: _CircleButton(
        icon: Icons.arrow_back_ios_new_rounded,
        onTap: widget.onBackTap,
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: _CircleButton(
            icon: widget.isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            color: widget.isFavorite ? AppColors.error : null,
            onTap: widget.onFavoriteTap,
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            if (images.isNotEmpty)
              PageView.builder(
                controller: _pageController,
                physics: const BouncingScrollPhysics(),
                allowImplicitScrolling: true,
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return CustomNetWorkImage(
                    imageUrl: "${EndPoints.imageStorage}/${images[index]}",
                    fit: BoxFit.cover,
                    raduis: 0,
                  );
                },
              )
            else
              const CustomNetWorkImage(
                imageUrl: "",
                fit: BoxFit.cover,
                raduis: 0,
              ),

            // Gradient Overlay (مع IgnorePointer لتمرير اللمس)
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.2),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.4),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Page Indicator
            if (images.length > 1)
              Positioned(
                bottom: 16.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    images.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 3.w),
                      width: _currentIndex == index ? 20.w : 6.w,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: _currentIndex == index
                            ? AppColors.primary
                            : Colors.white.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ),
                ),
              ),

            // Discount Badge
            if (hasOffer)
              PositionedDirectional(
                top: 100.h,
                start: 16.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Text(
                    '${widget.property.offerPercentage?.toInt()}% OFF',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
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

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  const _CircleButton({required this.icon, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(8.w),
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 6,
            ),
          ],
        ),
        child: Icon(icon, size: 20.sp, color: color ?? AppColors.textPrimary),
      ),
    );
  }
}
