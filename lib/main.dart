import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/app_services/local_services/cache_helper.dart';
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

  // 1. ضبط الـ System Overlay Style ليتماشى مع الخلفية والألوان الجديدة
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.background,
      systemNavigationBarIconBrightness: Brightness.dark,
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
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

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
            BlocProvider(
              create: (context) =>
                  PropertiesCubit(getIt.get<PropertiesRepoImpl>()),
            ),
          ],
          child: BlocBuilder<LanguageCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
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
                  scaffoldBackgroundColor: AppColors.scaffoldBackground,
                  fontFamily: 'Cairo',

                  // 2. Color Scheme المحدث بجميع الدرجات الجديدة
                  colorScheme: const ColorScheme.light(
                    primary: AppColors.primary,
                    onPrimary: AppColors.textWhite,
                    primaryContainer: AppColors.primarySoft,
                    secondary: AppColors.secondary,
                    onSecondary: AppColors.textPrimary,
                    secondaryContainer: AppColors.accentBeige,
                    surface: AppColors.surface,
                    onSurface: AppColors.textPrimary,
                    error: AppColors.error,
                    onError: AppColors.textWhite,
                  ),

                  // 3. توحيد الـ AppBar في كافة أرجاء الأبلكيشن
                  appBarTheme: const AppBarTheme(
                    backgroundColor: AppColors.background,
                    foregroundColor: AppColors.textPrimary,
                    elevation: 0,
                    scrolledUnderElevation: 0,
                    centerTitle: true,
                    systemOverlayStyle: SystemUiOverlayStyle(
                      statusBarColor: Colors.transparent,
                      statusBarIconBrightness: Brightness.dark,
                    ),
                  ),

                  // 4. توحيد الـ Bottom Navigation Bar بالألوان الجديدة
                  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                    backgroundColor: AppColors.surface,
                    selectedItemColor: AppColors.primary,
                    unselectedItemColor: AppColors.grey500,
                    elevation: 8,
                    type: BottomNavigationBarType.fixed,
                  ),

                  // 5. توحيد الـ ElevatedButton
                  elevatedButtonTheme: ElevatedButtonThemeData(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.textWhite,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  // 6. توحيد شكل وحواف الـ Card
                  cardTheme: CardThemeData(
                    color: AppColors.surface,
                    elevation: 2,
                    shadowColor: AppColors.shadow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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
