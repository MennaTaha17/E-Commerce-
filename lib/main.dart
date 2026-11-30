import 'package:flutter/material.dart';
import 'core/dependency_inj/dep_inj.dart';
import 'feature/auth/presentation/screens/login_screen.dart';
import 'feature/auth/presentation/screens/sign_up_screen.dart';
import 'feature/auth/presentation/screens/splash_screen.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce',
      theme: ThemeData(
      ),
        routes: {
      SplashScreen.routeName: (context) => SplashScreen(),
          LoginScreen.routeName:(context) => LoginScreen(),
          SignUpScreen.routeName:(context) => SignUpScreen()
        },
      initialRoute: LoginScreen.routeName,
    );
  }
}
