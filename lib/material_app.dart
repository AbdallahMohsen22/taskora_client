import 'dart:async';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/config/app_navigator.dart';
import 'package:taskora/core/constants/ui_constants.dart';
import 'package:taskora/core/router/route_logger.dart';
import 'package:taskora/core/router/router_generator.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_state.dart';
import 'package:taskora/core/theme/app_theme.dart';
import 'package:taskora/core/theme/cubit/theme_cubit.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';
import 'package:taskora/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/generated/l10n.dart';

import 'package:taskora/main_view.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  late final UserCubit _userCubit = di<UserCubit>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_userCubit.syncFcmTokenForCachedUser());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => di<FavoritesCubit>()..loadFavorites(),
        ),
        BlocProvider(create: (context) => di<CartCubit>()),
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => LanguageCubit()),
        BlocProvider(create: (context) => _userCubit),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, languageState) {
          return BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeState) {
              return ScreenUtilInit(
                designSize: Size(
                  Dimensions.designDeviceWidth,
                  Dimensions.designDeviceHeight,
                ),
                minTextAdapt: true,
                splitScreenMode: true,
                builder: (ctx, child) {
                  return MaterialApp(
                    navigatorKey: AppNavigator.navigatorKey,
                    debugShowCheckedModeBanner: false,
                    theme: AppTheme.lightTheme,
                    themeMode: themeState,
                    locale: languageState.locale,
                    localizationsDelegates: const [
                      S.delegate,
                      CountryLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    supportedLocales: S.delegate.supportedLocales,
                    title: UiConstants.appName,
                    onGenerateRoute: AppRouters.routeGenerator,
                    navigatorObservers: [RouteLogger()],
                    home: child,
                  );
                },
                child: const MainView(),
              );
            },
          );
        },
      ),
    );
  }
}
