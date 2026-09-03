import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/app_services/local_services/cache_helper.dart';
import 'core/app_services/local_services/cache_token.dart';
import 'core/app_services/remote_services/service_locator.dart';
import 'core/constants/app_colors.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'core/shared_cubits/lang_cubit/lang_cubit.dart';
import 'core/utils/app_bloc_observer.dart';
import 'features/layout/presentation/view_model/layout_cubit.dart';
import 'features/properties/data/repos/properties_repos_impl.dart';
import 'features/properties/presentation/view_model/properties_cubit.dart';
import 'lang/codegen_loader.g.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  try {
    await CacheHelper.init();
  } catch (e) {
    debugPrint("Error initializing CacheHelper: $e");
  }
  try {
    await EasyLocalization.ensureInitialized();
  } catch (e) {
    debugPrint("Error initializing EasyLocalization: $e");
  }
  setup();
  Bloc.observer = AppBlocObserver();
  runApp(
    EasyLocalization(
      startLocale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'lib/lang',
      saveLocale: true,
      fallbackLocale: const Locale('ar'),
      useOnlyLangCode: true,
      assetLoader: const CodegenLoader(),
      child: const AqaratApp(),
    ),
  );
}

class AqaratApp extends StatelessWidget {
  const AqaratApp({super.key});
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => LanguageCubit()),
            BlocProvider(create: (context) => LayoutCubit()),
            BlocProvider(     create: (context) => PropertiesCubit(getIt.get<PropertiesRepoImpl>()),),
          ],
          child: BlocBuilder<LanguageCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                key: ValueKey(locale.languageCode),
                title: 'GH Real Estate',
                debugShowCheckedModeBanner: false,
                navigatorKey: navigatorKey,
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: locale,
                theme: ThemeData(
                  useMaterial3: true,
                  brightness: Brightness.light,
                  primaryColor: AppColors.primary,
                  scaffoldBackgroundColor: AppColors.background,
                  fontFamily: 'Cairo',
                  colorScheme: const ColorScheme.light(
                    primary: AppColors.primary,
                    onPrimary: AppColors.textWhite,
                    secondary: AppColors.secondary,
                    onSecondary: AppColors.textWhite,
                    surface: AppColors.surface,
                    onSurface: AppColors.textPrimary,
                    error: AppColors.error,
                    onError: AppColors.textWhite,
                  ),
                  appBarTheme: const AppBarTheme(
                    backgroundColor: AppColors.surface,
                    foregroundColor: AppColors.textPrimary,
                    elevation: 0,
                    centerTitle: true,
                    systemOverlayStyle: SystemUiOverlayStyle.dark,
                  ),
                ),
                initialRoute: Routes.splash,
                onGenerateRoute: AppRouter.generateRoute,
              );
            },
          ),
        );
      },
    );
  }
}
