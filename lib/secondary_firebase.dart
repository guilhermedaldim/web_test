// ignore_for_file: unused_local_variable

import 'dart:io';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class SecondaryFirebase {
  static FirebaseAnalytics? secondaryAnalytics;

  static Future<void> initialize() async {
    FirebaseApp secondaryApp = Platform.isIOS
        ? await Firebase.initializeApp(
            name: 'flutter-login-nttdata',
            options: FirebaseOptions(
              apiKey: 'AIzaSyAePllCVOrOPzzUYavk60Swh4vqTOmxcWk',
              appId: '1:298499313216:ios:2ccc2642de941499f699a5',
              messagingSenderId: '298499313216',
              projectId: 'flutter-login-daldim',
            ),
          )
        : await Firebase.initializeApp(
            name: 'flutter-login-nttdata',
            options: FirebaseOptions(
              apiKey: 'AIzaSyBCKsVVtORuIMhVfG0qdPu-w9xdJWIBdys',
              appId: '1:298499313216:android:ed8e95fa5539cc94f699a5',
              messagingSenderId: '298499313216',
              projectId: 'flutter-login-daldim',
            ),
          );

    if (secondaryAnalytics != null) {
      // print(secondaryAnalytics!.app.options);
      secondaryAnalytics?.logAppOpen().then((_) {
        if (kDebugMode) {
          print('Secondary inicializado');
        }
      });
    }
  }

  static void logSecondaryEvent() {
    secondaryAnalytics?.logEvent(name: 'Secondary event').then((_) {
      if (kDebugMode) {
        print('Secondary event');
      }
    });
  }
}
