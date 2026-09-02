import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/features/popular_home_details/presentation/view_model/properties_details_states.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_bottom_bar.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_description_section.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_image_header.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_location_card.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_specs_card.dart';
import 'package:aqarat/features/popular_home_details/presentation/views/widgets/details_title_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:aqarat/core/constants/app_colors.dart';

import '../../../../core/app_services/remote_services/service_locator.dart';
import '../../data/repos/properties_details_repos_impl.dart';
import '../view_model/properties_details_cubit.dart';

class PopularHomeDetailsView extends StatelessWidget {
  const PopularHomeDetailsView({super.key, required this.propertyId});
  final int propertyId;
  @override
  Widget build(BuildContext context) {
    // final property =
    //     ModalRoute.of(context)!.settings.arguments as PropertyModel;
    return BlocProvider(
      create: (context) => PropertiesDetailCubit(getIt.get<PropertiesDetailsRepoImpl>())..getPropertiesDetails(propertyId: propertyId),
      child: BlocConsumer<PropertiesDetailCubit , PropertiesDetailsState>(
        listener: (context,state){},
        builder: (context,state){
          var propertiesDetailCubit = context.read<PropertiesDetailCubit>();
          var property;
          if(propertiesDetailCubit.propertiesDetailsModel!=null){
              property = propertiesDetailCubit.propertiesDetailsModel;
          }
          return
     state is PropertiesDetailsLoading ? Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          ) :
    state is PropertiesDetailsError ?  Scaffold(
      body: Center(
        child: Text(state.message),
      ),
    ):
            Scaffold(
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
        },
      ),
    );
  }
}
