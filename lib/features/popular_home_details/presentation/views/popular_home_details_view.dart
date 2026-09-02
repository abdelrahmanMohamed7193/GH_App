import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_bottom_bar.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_description_section.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_image_header.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_location_card.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_specs_card.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_title_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:aqarat/core/constants/app_colors.dart';

class PopularHomeDetailsView extends StatelessWidget {
  const PopularHomeDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final property =
        ModalRoute.of(context)!.settings.arguments as PropertyModel;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          DetailsImageHeader(
            property: property,
            onBackTap: () => context.pop(),
            onFavoriteTap: () {},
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
                DetailsLocationCard(property: property),
                SizedBox(height: 120.h),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: DetailsBottomBar(
        onCallTap: () {},
        onChatTap: () {},
        onBookTap: () {},
      ),
    );
  }
}
