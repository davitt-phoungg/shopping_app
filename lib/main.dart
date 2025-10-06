import 'package:firebase_core/firebase_core.dart';
import 'package:shop_app/layout/news_app/news_layout.dart';
import 'package:shop_app/layout/social_app/social_layout.dart';
import 'package:shop_app/modules/shop_app/on_boarding/on_boarding_screen.dart';
import 'package:shop_app/modules/social_app/social_login/social_login_screen.dart';
import 'package:shop_app/shared/components/constants.dart';
import 'package:shop_app/shared/cubit/cubit.dart';
import 'package:shop_app/shared/cubit/states.dart';
import 'package:shop_app/shared/network/local/cache_helper.dart';
import 'package:shop_app/shared/network/remote/dio_helpter.dart';
import 'package:shop_app/shared/styles/bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/shared/styles/theme.dart';

import 'layout/news_app/cubit/cubit.dart';
import 'layout/shop_app/cubit/cubit.dart';
import 'layout/shop_app/shop_layout.dart';
import 'layout/social_app/cubit/cubit.dart';
import 'modules/shop_app/login/shop_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // firebase
  // await Firebase.initializeApp();

  Bloc.observer = MyBlocObserver();
  DioHelper.init();
  await CacheHelper.init();

  bool isDark = CacheHelper.getData(key: 'isDark');

  Widget widget;

  bool onBoarding = CacheHelper.getData(key: 'onBoarding');

  bool token = CacheHelper.getData(key: 'token');

  if (onBoarding != null) {
    if (token != null) {
      widget = ShopLayout();
    } else {
      widget = ShopLoginScreen();
    }
  } else {
    widget = OnBoardingScreen();
  }

  // uId = CacheHelper.getData(key: 'uId') ?? '';
  //
  // if (uId != null) {
  //   widget = SocialLayout();
  // } else {
  //   widget = SocialLoginScreen();
  // }

  runApp(MyApp(isDark: isDark, startWidget: widget));
}

class MyApp extends StatelessWidget {
  final bool isDark;
  final Widget startWidget;

  MyApp({required this.isDark, required this.startWidget});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) =>
                  NewsCubit()
                    ..getBusiness()
                    ..getSports()
                    ..getScience(),
        ),
        BlocProvider(
          create:
              (BuildContext context) =>
                  AppCubit()..changeAppMode(fromShared: isDark),
        ),
        BlocProvider(
          create:
              (BuildContext context) =>
                  ShopCubit()
                    ..getHomeData()
                    ..getCategories()
                    ..getFavorites()
                    ..getUserData(),
        ),
        BlocProvider(
          create:
              (BuildContext context) =>
                  SocialCubit()..getUserData(),
        ),
      ],
      child: BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) => {},
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode:
                AppCubit.get(context).isDark ? ThemeMode.dark : ThemeMode.light,
            //home: startWidget,
            //home: SocialLayout(),
            home: ShopLayout(),
          );
        },
      ),
    );
  }
}
