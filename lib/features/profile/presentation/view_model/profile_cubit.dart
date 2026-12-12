import 'package:flutter/widgets.dart';
import 'package:aqarat/features/profile/data/models/profile_model.dart';
import 'package:aqarat/features/profile/data/repos/profile_repos.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_states.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo profileRepo;

  ProfileCubit(this.profileRepo) : super(ProfileInitialState());

  static ProfileCubit get(BuildContext context) =>
      BlocProvider.of<ProfileCubit>(context);

  ProfileModel? profileModel;

  Future<void> getProfileData() async {
    emit(GetProfileDataLoadingState());
    final result = await profileRepo.getProfileData();

    result.fold(
      (failure) => emit(GetProfileDataErrorState(failure.errMessage)),
      (data) {
        profileModel = data;
        emit(GetProfileDataSuccessState(data));
      },
    );
  }
}
