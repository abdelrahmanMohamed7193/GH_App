import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/constants/app_colors.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'features/layout/presentation/view_model/layout_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const AqaratApp());
}

class AqaratApp extends StatelessWidget {
  const AqaratApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MultiBlocProvider(
            providers: [
            // BlocProvider(create: (context) => LanguageCubit()),
        BlocProvider(create: (context) => LayoutCubit()),
          ],
          child: MaterialApp(
            title: 'عقارات',
            debugShowCheckedModeBanner: false,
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
          ),
        );
      },
    );
  }
}
