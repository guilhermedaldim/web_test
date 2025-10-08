/* import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:web_test/header_teste.dart';
import 'package:web_test/login_form_1.dart';
import 'package:web_test/stories.dart';

abstract class $AppRouter extends RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, PageFactory> pagesMap = {
    HomeRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const Scaffold(
          body: //StoriesPage(),
              //LoginForm1(),
              
        ),
      );
    },
  };
}

class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}
 */