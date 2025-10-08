import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tim_ds/design_system/design_system.dart';
import 'package:web_test/bottom_bar_test.dart';
import 'package:web_test/bug_1079388.dart';
import 'package:web_test/bug_865387.dart';
import 'package:web_test/buttons_test.dart';
import 'package:web_test/carousel_home.dart';
import 'package:web_test/carousel_novidades.dart';
import 'package:web_test/dropdown_test.dart';
import 'package:web_test/input_token_test.dart';
import 'package:web_test/stories.dart';
import 'package:web_test/tracking_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SemanticsBinding.instance.ensureSemantics();

  //await Firebase.initializeApp();
  //await TimDSFirebaseServiceApi.initializeApi();
  //await TimDSFirebaseService.initialize();
  //await SecondaryFirebase.initialize();

  HttpOverrides.global = MyHttpOverrides();

  runApp(const MainApp());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MainApp extends StatelessWidget {
  /* final _appRouter = AppRouter(); */

  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: TimDSTheme.defaultTheme,
      highContrastTheme: TimDSTheme.highContrastTheme,
      debugShowCheckedModeBanner: false,
      home:
          //TokenPage(), //DropdownPage(), //Bug865387Page(), //Bug1079388Page(),
          //BottomBarTest(), //TrackingPage(), //HeaderMobileCompactPage(),
          //CarouselNovidadesPage(),
          //AvatarAIPage(),
          //BottomBarTest(),
          /* FocusIssue(
        onPressed: () {
          print('onPressed');
        },
      ), */
          //ChatBubblesPage(),
          //CardMigracaoPage(),
          //const FirebaseAnalyticsPage(),
          //const UpgradeFlutter(), //const CardMediaPage(),
          //const ListCollapseContentPage(),
          //const InputFocusPage(),
          //const StoreCarrouselPage(),
          //const ButtonsPage(),
          //const HomeCarrousel(),
          //const Bug865387Page(),
          //const SelectorsPage(),
          //const Bug841665Page(), //const BottomBarTest(),
          //StoriesPage(),
          //const EducationPage(),
          //const CategoriesPage(),
          //const Bug862571Page(),
          //const Bug862573Page(),
          //const Bug859982Page(),
          //const Bug840138Page(),
          //const Bug8088351(),
          //const SupplyPage(),
          //const CalendarPage(),
          //const EditDependentsPage(),
          //const CategoriesPage(),

          //const ButtonsPage1(),
          //const CarouselPage(),
          //GenericSlotTest(),

          const StoriesPage(),
      //const LoginForm1(),
      //const BottomSheetPage(),
      //const TokenPage(),
      //const StorePage(),

      //const DropdownPage(),
      //const Captcha(),
      //showSemanticsDebugger: true,
      builder: (context, child) {
        return MediaQuery.withClampedTextScaling(
          maxScaleFactor: 2.0,
          minScaleFactor: 0.5,
          child: child!,
        );
      },
      localizationsDelegates: const [
        GlobalCupertinoLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('pt', 'BR'),
        Locale('en', 'US'),
      ],
      locale: const Locale('pt', 'BR'),
    );
  }
}
