import 'package:aqarat/features/profile/data/repos/profile_repos_impl.dart';
import 'package:aqarat/features/properties_details/data/repos/properties_details_repos_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../../features/auth/forget_password/data/repos/forget_password_repo_impl.dart';
import '../../../features/auth/login/data/repos/login_repos_imple.dart';
import '../../../features/auth/register/data/repos/register_repos_imple.dart';
import '../../../features/auth/reset_password/data/repos/reset_password_repo_impl.dart';
import '../../../features/auth/verify_email/data/repos/verify_email_repos_imple.dart';
import '../../../features/company_formation/data/repos/company_formation_repo_impl.dart';
import '../../../features/company_formation/presentation/view_model/company_formation_cubit.dart';
import '../../../features/fav/data/repos/fav_repos_impl.dart';
import '../../../features/fav/presentation/view_model/fav_cubit.dart';
import '../../../features/home/data/repos/home_repos_imple.dart';
import '../../../features/list_property/data/repos/list_property_repo_impl.dart';
import '../../../features/list_property/presentation/view_model/list_property_cubit.dart';
import '../../../features/my_bookings/data/repos/my_bookings_repo_impl.dart';
import '../../../features/my_bookings/presentation/view_model/my_bookings_cubit.dart';
import '../../../features/profile/presentation/view_model/profile_cubit.dart'; // <--- Import الـ ProfileCubit
import '../../../features/properties/data/repos/properties_repos_impl.dart';
import 'api_service.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));

  getIt.registerSingleton<RegisterRepoImpl>(
    RegisterRepoImpl(getIt.get<ApiService>()),
  );
  getIt.registerSingleton<VerifyEmailRepoImpl>(
    VerifyEmailRepoImpl(getIt.get<ApiService>()),
  );
  getIt.registerSingleton<LoginRepoImpl>(
    LoginRepoImpl(getIt.get<ApiService>()),
  );
  getIt.registerSingleton<HomeRepoImpl>(HomeRepoImpl(getIt.get<ApiService>()));
  getIt.registerSingleton<ForgetPasswordRepoImpl>(
    ForgetPasswordRepoImpl(getIt.get<ApiService>()),
  );
  getIt.registerSingleton<ResetPasswordRepoImpl>(
    ResetPasswordRepoImpl(getIt.get<ApiService>()),
  );
  getIt.registerSingleton<PropertiesDetailsRepoImpl>(
    PropertiesDetailsRepoImpl(getIt.get<ApiService>()),
  );
  getIt.registerSingleton<PropertiesRepoImpl>(
    PropertiesRepoImpl(getIt.get<ApiService>()),
  );

  // My Bookings
  getIt.registerSingleton<MyBookingsRepoImpl>(
    MyBookingsRepoImpl(getIt.get<ApiService>()),
  );

  getIt.registerLazySingleton<MyBookingsCubit>(
    () => MyBookingsCubit(getIt<MyBookingsRepoImpl>()),
  );

  // Favorites
  getIt.registerSingleton<FavRepoImpl>(FavRepoImpl(getIt.get<ApiService>()));

  getIt.registerLazySingleton<FavCubit>(() => FavCubit(getIt<FavRepoImpl>()));

  // Profile
  getIt.registerSingleton<ProfileRepoImpl>(
    ProfileRepoImpl(getIt.get<ApiService>()),
  );

  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(getIt<ProfileRepoImpl>()),
  );

  // List Property
  getIt.registerSingleton<ListPropertyRepoImpl>(
    ListPropertyRepoImpl(getIt.get<ApiService>()),
  );

  getIt.registerFactory<ListPropertyCubit>(
    () => ListPropertyCubit(
      getIt<ListPropertyRepoImpl>(),
      getIt<PropertiesRepoImpl>(),
    ),
  );

  // Company Formation
  getIt.registerSingleton<CompanyFormationRepoImpl>(
    CompanyFormationRepoImpl(getIt.get<ApiService>()),
  );

  getIt.registerFactory<CompanyFormationCubit>(
    () => CompanyFormationCubit(getIt<CompanyFormationRepoImpl>()),
  );
}
