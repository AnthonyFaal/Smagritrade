import 'dart:ui';
import 'package:client/Wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'firebase_options.dart';
import 'src/screens/auth/Signin.Page.dart';
import 'src/screens/auth/Signup.page.dart';
import 'src/screens/home/Home.Page.dart';
import 'src/screens/home/Farms/AddFarm.dart';
import 'src/screens/messages/messages.screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

   await SystemChrome.setPreferredOrientations([
    
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Color hexToColor(String code) {
    return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smagritrade',
      theme: ThemeData.light(),
      initialRoute: '/wrapper',
      routes: {
        '/wrapper': (context) => Wrapper(),
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/home': (context) => HomeScreen(),
        '/register': (context) => SignupScreen(),
        '/addfarm': (context) => AddFarmScreen(),
        '/messages': (context) => MessagesPage(),
      },
    );
  }
}
