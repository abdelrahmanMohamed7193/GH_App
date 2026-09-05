import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/constants/app_properties.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/fav/data/models/fav_model.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/popular_homes/presentation/views/widgets/popular_homes_app_bar.dart';
import 'package:aqarat/features/popular_homes/presentation/views/widgets/property_grid_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopularHomesView extends StatelessWidget {
  const PopularHomesView({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final hasDiscount = arguments is Map && arguments['hasDiscount'] == true;
    final properties = AppProperties.defaultProperties;

    return BlocProvider<FavCubit>(
      create: (context) => getIt<FavCubit>(),
      child: FavoritesLoader(
        child: Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: Column(
            children: [
              PopularHomesAppBar(),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: GridView.builder(
                        key: ValueKey(hasDiscount),
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.only(top: 16.h, bottom: 24.h),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: 14.h,
                          crossAxisSpacing: 14.w,
                          childAspectRatio: 0.68,
                        ),
                        itemCount: properties.length,
                        itemBuilder: (context, index) {
                          final property = properties[index];
                          return BlocBuilder<FavCubit, FavState>(
                            builder: (context, favState) {
                              final favCubit = context.read<FavCubit>();
                              final isFav = favCubit.isFavorite(property.id);

                              return PropertyGridCard(
                                property: property.copyWith(isFavorite: isFav),
                                onTap: () {
                                  context.pushNamed(
                                    Routes.popularHomeDetails,
                                    arguments: property,
                                  );
                                },
                                onFavoriteTap: () {
                                  favCubit.toggleFavorite(
                                    FavModel(
                                      id: property.id,
                                      title: property.location,
                                      status: property.status,
                                      price: property.price,
                                      city: property.location,
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
