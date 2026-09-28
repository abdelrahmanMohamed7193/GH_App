import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/list_property/data/repos/list_property_repo_impl.dart';
import 'package:aqarat/features/list_property/presentation/view_model/list_property_cubit.dart';
import 'package:aqarat/features/list_property/presentation/view_model/list_property_states.dart';
import 'package:aqarat/features/list_property/presentation/views/widgets/list_property_button.dart';
import 'package:aqarat/features/list_property/presentation/views/widgets/list_property_form.dart';
import 'package:aqarat/features/list_property/presentation/views/widgets/list_property_header.dart';
import 'package:aqarat/features/properties/data/repos/properties_repos_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListPropertyView extends StatefulWidget {
  const ListPropertyView({super.key});

  @override
  State<ListPropertyView> createState() => _ListPropertyViewState();
}

class _ListPropertyViewState extends State<ListPropertyView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ListPropertyCubit(
        getIt.get<ListPropertyRepoImpl>(),
        getIt.get<PropertiesRepoImpl>(),
      )..getCities(),
      child: BlocListener<ListPropertyCubit, ListPropertyState>(
        listener: (context, state) {},
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            scrolledUnderElevation: 0,
            iconTheme: const IconThemeData(color: AppColors.textPrimary),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const ListPropertyHeader(),
                    SizedBox(height: 20.h),
                    const ListPropertyForm(),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Container(
            color: AppColors.background,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: SafeArea(child: ListPropertyButton(formKey: _formKey)),
          ),
        ),
      ),
    );
  }
}
