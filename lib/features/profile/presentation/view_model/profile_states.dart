import '../../data/models/profile_model.dart';

abstract class ProfileState {}

class ProfileInitialState extends ProfileState {}

class GetProfileDataLoadingState extends ProfileState {}

class GetProfileDataSuccessState extends ProfileState {
  final ProfileModel profileModel;
  GetProfileDataSuccessState(this.profileModel);
}

class GetProfileDataErrorState extends ProfileState {
  final String error;
  GetProfileDataErrorState(this.error);
}
