import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeBannerSlider extends StatefulWidget {
  final List<BannerItem>? banners;
  final ValueChanged<BannerItem>? onBannerTap;

  const HomeBannerSlider({
    super.key,
    this.banners,
    this.onBannerTap,
  });

  @override
  State<HomeBannerSlider> createState() => _HomeBannerSliderState();
}

class _HomeBannerSliderState extends State<HomeBannerSlider> {
  int _currentIndex = 0;
  late final List<BannerItem> _banners;

  @override
  void initState() {
    super.initState();
    _banners = widget.banners ?? _defaultBanners;
  }

  static final List<BannerItem> _defaultBanners = [
    const BannerItem(
      id: 1,
      title: LangKeys.findYourDreamHome,
      subtitle: LangKeys.explorePremiumProperties,
      imagePath:
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=1200&q=80',
      gradientColors: [AppColors.primaryDark, AppColors.primary],
    ),
    const BannerItem(
      id: 2,
      title: LangKeys.specialOffers,
      subtitle: LangKeys.specialOffersSubtitle,
      imagePath:
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=80',
      gradientColors: [AppColors.primary, AppColors.primaryLight],
    ),
    const BannerItem(
      id: 3,
      title: LangKeys.newArrivals,
      subtitle: LangKeys.newArrivalsSubtitle,
      imagePath:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1200&q=80',
      gradientColors: [AppColors.primaryLight, AppColors.secondary],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: _banners.length,
          options: CarouselOptions(
            height: 180.h,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: false,
            scrollDirection: Axis.horizontal,
            onPageChanged: (index, _) {
              setState(() => _currentIndex = index);
            },
          ),
          itemBuilder: (context, index, _) {
            return _buildBannerCard(_banners[index]);
          },
        ),
        SizedBox(height: 12.h),
        _buildIndicator(),
      ],
    );
  }

  Widget _buildBannerCard(BannerItem banner) {
    return GestureDetector(
      onTap: () => widget.onBannerTap?.call(banner),
      child: Container(
        margin: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackgroundImage(banner.imagePath),
              _buildGradientOverlay(),
              _buildContent(banner),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundImage(String imagePath) {
    if (imagePath.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: imagePath,
        fit: BoxFit.cover,
        placeholder: (_, _) => Shimmer.fromColors(
          baseColor: AppColors.grey300,
          highlightColor: AppColors.grey100,
          child: Container(color: AppColors.surface),
        ),
        errorWidget: (_, _, _) => _buildPlaceholder(),
      );
    }
    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.home_work_outlined,
          color: AppColors.surface.withValues(alpha: 0.3),
          size: 60.sp,
        ),
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.1),
            Colors.black.withValues(alpha: 0.5),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BannerItem banner) {
    return PositionedDirectional(
      start: 20.w,
      end: 20.w,
      bottom: 20.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr(banner.title),
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textWhite,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            context.tr(banner.subtitle),
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textWhite.withValues(alpha: 0.85),
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator() {
    return AnimatedSmoothIndicator(
      activeIndex: _currentIndex,
      count: _banners.length,
      effect: ExpandingDotsEffect(
        dotHeight: 8.h,
        dotWidth: 8.w,
        expansionFactor: 3,
        spacing: 6.w,
        activeDotColor: AppColors.primary,
        dotColor: AppColors.grey300,
      ),
    );
  }
}

class BannerItem {
  final int id;
  final String title;
  final String subtitle;
  final String imagePath;
  final List<Color> gradientColors;

  const BannerItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.gradientColors,
  });
}
